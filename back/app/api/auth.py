from fastapi import APIRouter, Depends, HTTPException, status, Response, Request, Cookie
from fastapi.security import OAuth2PasswordRequestForm
from sqlalchemy.orm import Session
from app.models.user import User
from typing import Optional
from passlib.context import CryptContext
 
from app.core.database import get_db
from app.core.dependencies import get_current_user
from app.schemas.auth import LoginRequest, TokenResponse, UserResponse, ChangePasswordRequest, UserCreate, UserOut
from app.services.auth import (
    get_user_by_username,
    verify_password,
    create_access_token,
    create_refresh_token,
    verify_refresh_token,
    revoke_refresh_token,
    hash_password
)
from app.config import settings

router = APIRouter(prefix="/auth", tags=["auth"])
pwd = CryptContext(schemes=["bcrypt"], deprecated="auto")

REFRESH_COOKIE_NAME = "refresh_token"
COOKIE_EXPIRES = settings.REFRESH_TOKEN_EXPIRES_DAYS * 24 * 60 * 60

@router.post("create-user", response_model=UserOut, status_code=201)
def create_user(payload: UserCreate, db: Session = Depends(get_db)):
    if db.query(User).filter(User.username == payload.username).first():
        raise HTTPException(400, "username already taken")

    user = User(
        username=payload.username,
        password_hash=pwd.hash(payload.password),
        role=payload.role,
    )
    db.add(user)
    db.commit()
    db.refresh(user)
    return user

def _set_refresh_cookie(response: Response, token: str):
    response.set_cookie(
        key=REFRESH_COOKIE_NAME,
        value=token,
        httponly=True,
        secure=False,
        samesite="lax",
        max_age=COOKIE_EXPIRES,
        path="/",
    )
 
@router.post("/login", response_model=TokenResponse)
def login(
    response: Response,
    form_data: OAuth2PasswordRequestForm = Depends(),
    db: Session = Depends(get_db)
):
    user = get_user_by_username(db, form_data.username)
    if not user or not verify_password(form_data.password, user.password_hash):
        raise HTTPException(status_code=401, detail="Invalid credentials")
    
    access_token = create_access_token(user.id, user.username, user.role.value)
    refresh_token = create_refresh_token(db, user.id)
    _set_refresh_cookie(response, refresh_token)
    
    return TokenResponse(
        access_token=access_token,
        user=UserResponse.model_validate(user),
    )

@router.post("/refresh", response_model=TokenResponse)
def refresh(
    response: Response,
    db: Session = Depends(get_db),
    refresh_token: Optional[str] = Cookie(default=None, alias=REFRESH_COOKIE_NAME),
):
    if not refresh_token:
        raise HTTPException(status_code=401, detail="No refresh token")
    
    user = verify_refresh_token(db, refresh_token)
    if not user:
        raise HTTPException(status_code=401, detail="Invalid or expired refresh token")
    
    access_token = create_access_token(user.id, user.username, user.role.value)
    
    return TokenResponse(
        access_token=access_token,
        user=UserResponse.model_validate(user),
    )
 
@router.post("/logout", status_code=status.HTTP_204_NO_CONTENT)
def logout(
    response: Response,
    db: Session = Depends(get_db),
    refresh_token: Optional[str] = Cookie(default=None, alias=REFRESH_COOKIE_NAME),
):
    if refresh_token:
        revoke_refresh_token(db, refresh_token)
    
    response.delete_cookie(key=REFRESH_COOKIE_NAME, path="/api/auth")
    return None
 
@router.get("/me", response_model=UserResponse)
def me(current_user=Depends(get_current_user)):
    return UserResponse.model_validate(current_user)

@router.patch("/change-password")
def change_password(
    body: ChangePasswordRequest,
    db: Session = Depends(get_db),
    current_user = Depends(get_current_user),
):
    if not verify_password(
        body.current_password,
        current_user.password_hash
    ):
        raise HTTPException(
            status_code=400,
            detail="Current password is incorrect"
        )

    current_user.password_hash = hash_password(
        body.new_password
    )

    db.add(current_user)
    db.commit()

    return {
        "message": "Password changed"
    }
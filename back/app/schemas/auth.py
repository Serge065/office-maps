from pydantic import BaseModel, Field
from typing import Optional
from datetime import datetime

from app.models.user import UserRole

class ChangePasswordRequest(BaseModel):
    current_password: str
    new_password: str
    
class LoginRequest(BaseModel):
    username: str
    password: str

class UserResponse(BaseModel):
    id: int
    username: str
    role: UserRole
    
    model_config = {"from_attributes": True}
    
class TokenResponse(BaseModel):
    access_token: str
    token_type: str = "bearer"
    user: UserResponse
    
class UserCreate(BaseModel):
    username: str
    password: str
    role: str = "user"


class UserUpdate(BaseModel):
    role: Optional[str] = None
    password: Optional[str] = None


class UserOut(BaseModel):
    id: int
    username: str
    role: str

    class Config:
        from_attributes = True
from app.core.database import SessionLocal, engine, Base
from app.models.user import User, UserRole
from app.services.auth import hash_password

def init_database():
    Base.metadata.create_all(bind=engine)
    
    db = SessionLocal()
    
    try:
        user_count = db.query(User).count()
        
        if user_count > 0:
            return

        admin = User(
            username = "admin",
            password_hash = hash_password("12345678"),
            role=UserRole.admin
        )
        
        user = User(
                    username = "user",
                    password_hash = hash_password("12345678"),
                    role=UserRole.user
                )
        
        mod = User(
            username = "moderator",
            password_hash = hash_password("12345678"),
            role=UserRole.mod
        )
        
        db.add(admin)
        db.add(user)
        db.add(mod)
        
        db.commit()
    except Exception as e: db.rollback()
    finally: db.close()
from sqlalchemy.orm import Session
from . import models, schemas
from passlib.context import CryptContext

# Use pbkdf2_sha256 for password hashing to avoid platform bcrypt issues during local dev
pwd_context = CryptContext(schemes=["pbkdf2_sha256"], deprecated="auto")

def get_user_by_email(db: Session, email: str):
    return db.query(models.User).filter(models.User.email == email).first()

def create_user(db: Session, user: schemas.UserCreate):
    hashed = pwd_context.hash(user.password)
    db_user = models.User(email=user.email, hashed_password=hashed, full_name=user.full_name, role=user.role)
    db.add(db_user)
    db.commit()
    db.refresh(db_user)
    return db_user

def authenticate_user(db: Session, email: str, password: str):
    user = get_user_by_email(db, email)
    if not user:
        return None
    if not pwd_context.verify(password, user.hashed_password):
        return None
    return user

def list_services(db: Session, skip: int = 0, limit: int = 20):
    return db.query(models.Service).offset(skip).limit(limit).all()

import datetime

def create_session(db: Session, user_id: int, session_in: schemas.SessionCreate):
    start = session_in.start_time
    duration = 60
    if session_in.service_id:
        svc = db.query(models.Service).filter(models.Service.id == session_in.service_id).first()
        if svc:
            duration = svc.duration_minutes
    end = start + datetime.timedelta(minutes=duration)
    db_sess = models.Session(
        user_id=user_id,
        expert_id=session_in.expert_id,
        service_id=session_in.service_id,
        start_time=start,
        end_time=end,
        mode=session_in.mode,
        status="requested",
    )
    db.add(db_sess)
    db.commit()
    db.refresh(db_sess)
    return db_sess


def list_sessions_for_user(db: Session, user_id: int):
    return db.query(models.Session).filter(models.Session.user_id == user_id).all()

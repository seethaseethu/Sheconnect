from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker, declarative_base
from ..core.config import DATABASE_URL

# For local development, fall back to a local SQLite file if DATABASE_URL is not set.
_DATABASE_URL = DATABASE_URL or "sqlite:///./dev.db"

# SQLite needs check_same_thread disabled for SQLAlchemy in single-threaded mode
connect_args = {}
if _DATABASE_URL.startswith("sqlite"):
    connect_args = {"check_same_thread": False}

engine = create_engine(_DATABASE_URL, pool_pre_ping=True, connect_args=connect_args)
SessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)
Base = declarative_base()

def get_db():
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()

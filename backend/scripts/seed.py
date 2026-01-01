"""Simple seed script for SheConnect (SQLite / dev).
Run: .venv\Scripts\python.exe scripts\seed.py
"""
import os, sys
# ensure project root is on PYTHONPATH so `import app` works when run from scripts/
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
if ROOT not in sys.path:
    sys.path.insert(0, ROOT)

from app.db.session import SessionLocal
from app import models
import datetime

def seed():
    db = SessionLocal()
    # Create a user (client)
    user = models.User(email="alice@example.com", full_name="Alice Doe", hashed_password="notused", role="user")
    db.add(user)
    db.commit()
    db.refresh(user)

    # Create an expert user
    expert_user = models.User(email="expert1@example.com", full_name="Expert One", hashed_password="notused", role="expert")
    db.add(expert_user)
    db.commit()
    db.refresh(expert_user)

    expert = models.Expert(user_id=expert_user.id, bio="Career coach for women", skills="career,interview,coaching", hourly_rate=1500.0, verified=True)
    db.add(expert)
    db.commit()
    db.refresh(expert)

    svc = models.Service(expert_id=expert.id, title="Resume Review & Interview Prep", description="1:1 resume & interview preparation session", duration_minutes=60)
    db.add(svc)
    db.commit()
    db.refresh(svc)

    print("Seeded: user", user.email)
    print("Seeded: expert", expert_user.email)
    print("Seeded: service", svc.title)

    db.close()

if __name__ == '__main__':
    seed()

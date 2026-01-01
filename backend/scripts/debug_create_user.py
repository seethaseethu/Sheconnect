import os, sys
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
if ROOT not in sys.path:
    sys.path.insert(0, ROOT)

from app.db.session import SessionLocal
from app import crud, schemas

s = SessionLocal()
user_in = schemas.UserCreate(email='bobcreate@example.com', password='secret123', full_name='Bob Create')
try:
    u = crud.create_user(s, user_in)
    print('created', u.email, 'id', u.id)
except Exception as e:
    import traceback
    traceback.print_exc()
finally:
    s.close()

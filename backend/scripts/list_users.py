import os, sys
# ensure project root is on PYTHONPATH so `import app` works when run from scripts/
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
if ROOT not in sys.path:
    sys.path.insert(0, ROOT)

from app.db.session import SessionLocal
from app import models

s = SessionLocal()
print('users:')
for u in s.query(models.User).all():
    print(u.id, u.email, u.full_name, u.role)

s.close()

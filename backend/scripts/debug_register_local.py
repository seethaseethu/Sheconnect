import os, sys
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
if ROOT not in sys.path:
    sys.path.insert(0, ROOT)

from fastapi.testclient import TestClient
from app.main import app

client = TestClient(app)
resp = client.post('/auth/register', json={'email':'localbob@example.com','password':'secret123','full_name':'Local Bob'})
print('status', resp.status_code)
print('body', resp.text)

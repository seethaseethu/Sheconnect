"""
Minimal smoke tests for SheConnect API (register, token, services, booking)
Run: .venv\Scripts\python.exe scripts\test_flow.py
"""
import requests
BASE = "http://127.0.0.1:8000"

print('health ->', requests.get(BASE + '/health').json())

# list services
r = requests.get(BASE + '/users/services')
print('services ->', r.status_code, r.json())

# Register a new user
reg = requests.post(BASE + '/auth/register', json={'email':'bob@example.com','password':'secret123','full_name':'Bob Test'})
print('register ->', reg.status_code, reg.json() if reg.status_code<400 else reg.text)

# Get token
tok = requests.post(BASE + '/auth/token', data={'username':'bob@example.com','password':'secret123'})
print('token ->', tok.status_code, tok.json() if tok.status_code<400 else tok.text)
if tok.status_code!=200:
    print('token failed:', tok.status_code, tok.text)
    raise SystemExit(1)
access = tok.json()['access_token']
headers = {'Authorization': f'Bearer {access}'}

# Book a session (use seeded expert/service IDs)
svcs = requests.get(BASE + '/users/services').json()
if not svcs:
    print('no services to book')
    raise SystemExit(1)
else:
    svc = svcs[0]
    # pick expert id from svc (we need expert id) - assume expert id is present via service->expert_id
    payload = {
        'expert_id': svc.get('expert_id', 1),
        'service_id': svc['id'],
        'start_time': '2030-01-01T10:00:00'
    }
    book = requests.post(BASE + '/sessions/', json=payload, headers=headers)
    print('book ->', book.status_code, book.json() if book.status_code<400 else book.text)

    if book.status_code!=200:
        print('booking failed')
        raise SystemExit(1)

    my = requests.get(BASE + '/sessions/me', headers=headers)
    print('my sessions ->', my.status_code, my.json() if my.status_code<400 else my.text)
    if my.status_code!=200:
        print('listing sessions failed')
        raise SystemExit(1)

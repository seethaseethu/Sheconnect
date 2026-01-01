import requests
BASE = 'http://127.0.0.1:8000'
resp = requests.post(BASE + '/auth/token', data={'username':'bob@example.com','password':'secret123'})
print(resp.status_code)
print(resp.text)

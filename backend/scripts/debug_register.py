import requests

url = 'http://127.0.0.1:8000/auth/register'
payload = {'email':'bob4@example.com','password':'secret123','full_name':'Bob 4'}
resp = requests.post(url, json=payload)
print('status', resp.status_code)
print('body', resp.text)

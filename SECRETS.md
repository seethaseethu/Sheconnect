# Secrets & Keys — SheConnect

This document explains how to obtain required service keys (Netlify, Firebase, Razorpay, etc.), where to store them, and sample `.env` / GitHub Secrets names you should use. Follow these steps to prepare secrets for local development and CI/CD (Netlify & GitHub Actions).

---

## 🔐 Which secrets you'll need
- Backend (store in Railway or host env vars):
  - DATABASE_URL
  - JWT_SECRET_KEY
  - ACCESS_TOKEN_EXPIRE_MINUTES
  - ALLOWED_HOSTS
  - RAZORPAY_KEY_ID (test)
  - RAZORPAY_KEY_SECRET (test)
  - RAZORPAY_WEBHOOK_SECRET
  - FIREBASE_SERVICE_ACCOUNT_JSON (service account JSON or base64-encoded JSON)
  - SENDGRID_API_KEY (optional)
  - SENTRY_DSN (optional)

- Frontend (Netlify env vars):
  - REACT_APP_API_URL
  - (Optional) FIREBASE_CONFIG (web firebase config object)

- CI / deploy (GitHub Secrets):
  - NETLIFY_AUTH_TOKEN
  - NETLIFY_SITE_ID
  - RAILWAY_TOKEN (if using Railway CLI)
  - FIREBASE_SERVICE_ACCOUNT (base64 or JSON)
  - RAZORPAY_KEY_ID
  - RAZORPAY_KEY_SECRET

> Note: Never commit actual secret values to git. Keep them in host env or GitHub Secrets.

---

## Step-by-step: Get each secret

### 1) Netlify (Site ID and Personal Access Token)
1. Create a Netlify account and add your site (New site from Git).
2. Get the **Site ID**: Settings → Site information → Site details → *Site ID*.
3. Create a Personal Access Token: User menu → User settings → Applications → Personal access tokens → New access token.
4. Save **NETLIFY_SITE_ID** and **NETLIFY_AUTH_TOKEN** into GitHub Secrets or Netlify Environment Variables.

CLI tip (set env using Netlify CLI):
- Install: `npm i -g netlify-cli`
- Set a variable: `netlify env:set REACT_APP_API_URL https://api.yourdomain.com --site=$NETLIFY_SITE_ID`

---

### 2) Firebase (Service Account for FCM & Admin SDK)
1. Go to [Firebase Console](https://console.firebase.google.com/) and create/select your project.
2. For **server** messaging, create a service account key:
   - Project Settings (⚙️) → Service accounts → Generate new private key → download JSON.
3. Save the JSON file securely. You'll put the **raw JSON** or **base64-encoded JSON** into a secret named `FIREBASE_SERVICE_ACCOUNT` (GitHub secret) or `FIREBASE_SERVICE_ACCOUNT_JSON` (Railway/host env).
4. For mobile clients: download `google-services.json` (Android) and `GoogleService-Info.plist` (iOS) from Project settings → Your apps and add them to your mobile project (not a secret).
5. For web FCM: copy the Firebase config object (apiKey, authDomain, projectId, messagingSenderId, appId) into `FIREBASE_CONFIG` (Netlify env) to let web client register for push.

Encoding example (base64) — Linux/macOS:
```bash
cat service-account.json | base64 | pbcopy   # copy to clipboard
```
Windows PowerShell (Base64):
```powershell
[Convert]::ToBase64String([System.Text.Encoding]::UTF8.GetBytes((Get-Content .\\service-account.json -Raw))) | clip
```

In GitHub Actions you can decode it at runtime:
```yaml
- name: Restore Firebase key
  run: echo "$FIREBASE_SERVICE_ACCOUNT" | base64 -d > firebase-service-account.json
  env:
    FIREBASE_SERVICE_ACCOUNT: ${{ secrets.FIREBASE_SERVICE_ACCOUNT }}
```

---

### 3) Razorpay (test keys + webhook secret)
1. Sign in to Razorpay Dashboard (or create account) and switch to **Test Mode**.
2. Create API keys: Dashboard → Settings → API Keys → Generate Key (Key ID & Key Secret). Save them as `RAZORPAY_KEY_ID` and `RAZORPAY_KEY_SECRET`.
3. Create Webhook endpoint in Razorpay Dashboard → Webhooks → Add new webhook:
   - URL: `https://api.yourdomain.com/payments/razorpay/webhook`
   - Events: `payment.captured`, `order.paid`, `payment.failed` (choose the ones you need)
   - Copy the generated **Webhook Secret** (used to verify signatures). Save as `RAZORPAY_WEBHOOK_SECRET`.

Quick test (create order): send POST `/payments/razorpay/create_order` from your UI/backend. For local testing, use ngrok to expose your local server and use that as webhook URL in dashboard.

Verify signature in backend (Python example):
```python
import hmac, hashlib

def verify_signature(body, razorpay_signature, webhook_secret):
    expected = hmac.new(webhook_secret.encode(), body, hashlib.sha256).hexdigest()
    return hmac.compare_digest(expected, razorpay_signature)
```

---

### 4) Railway / Postgres
1. Create a Railway project and add a Postgres plugin — Railway will expose `DATABASE_URL`.
2. Save `DATABASE_URL` in Railway project variables or in GitHub Secrets if using deploy workflows.

---

### 5) GitHub Secrets — recommended names
Store these in GitHub repo → Settings → Secrets & Variables → Actions → New repository secret:
- NETLIFY_AUTH_TOKEN
- NETLIFY_SITE_ID
- RAILWAY_TOKEN
- DATABASE_URL
- JWT_SECRET_KEY
- RAZORPAY_KEY_ID
- RAZORPAY_KEY_SECRET
- RAZORPAY_WEBHOOK_SECRET
- FIREBASE_SERVICE_ACCOUNT (base64 string of JSON)
- SENDGRID_API_KEY
- SENTRY_DSN

---

## Example local `.env` (do not commit this file)
Create `backend/.env` locally (add `backend/.env` to `.gitignore`):

```
DATABASE_URL=postgresql://user:pass@host:5432/dbname
JWT_SECRET_KEY=replace_this_with_a_strong_secret
ACCESS_TOKEN_EXPIRE_MINUTES=60
ALLOWED_HOSTS=localhost,127.0.0.1,yourdomain.com
RAZORPAY_KEY_ID=rzp_test_XXXX
RAZORPAY_KEY_SECRET=YYYYY
RAZORPAY_WEBHOOK_SECRET=ZZZZZ
# you can store raw JSON or base64 of it (recommended to base64 for env storage)
FIREBASE_SERVICE_ACCOUNT_JSON=BASE64_ENCODED_JSON
```

To write decoded JSON locally (Linux/macOS):
```bash
echo "$FIREBASE_SERVICE_ACCOUNT_JSON" | base64 -d > backend/firebase-service-account.json
```

On Windows PowerShell:
```powershell
[System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String($env:FIREBASE_SERVICE_ACCOUNT_JSON)) | Out-File -Encoding utf8 backend\\firebase-service-account.json
```

---

## Quick checklist to finish setup
1. Create accounts (Netlify, Firebase, Razorpay, Railway). ✅
2. Add GitHub secrets (see recommended names). ✅
3. Add Netlify env `REACT_APP_API_URL` and any `FIREBASE_CONFIG` for web. ✅
4. Deploy backend to Railway and confirm `DATABASE_URL` set. ✅
5. Configure Razorpay webhook to `https://<backend>/payments/razorpay/webhook` and add `RAZORPAY_WEBHOOK_SECRET` to secrets. ✅
6. Add Firebase service account JSON to secrets as `FIREBASE_SERVICE_ACCOUNT` (base64). ✅
7. Run `python scripts/test_flow.py` and `npm run cy:run` to validate flows (adjust to production endpoints if testing deployed instances). ✅

---

## Security best practices
- Rotate keys periodically and remove unused keys.
- Give least privilege permissions.
- Do not commit secrets to Git.
- Use GitHub Secrets and host provider variable stores.

---

If you'd like, I can:
- Create a sample `secrets.example.env` file in the repo (without real values) for you to fill in. ✅
- Add GitHub Actions steps to decode `FIREBASE_SERVICE_ACCOUNT` and write to a file at runtime. ✅

Which of these two would you like me to add now? (or tell me if you want me to create the actual secrets in your Netlify/Railway accounts if you share tokens securely.)
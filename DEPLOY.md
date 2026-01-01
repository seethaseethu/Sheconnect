# Deployment guide — SheConnect (MVP)

This guide shows a simple, recommended deployment flow:

- Frontend: Netlify (static site hosting)
- Backend: Railway (FastAPI) or Docker on VPS
- Database: Railway Postgres or managed Postgres (production)
- Domain: `www.sheconnect.com` (configure DNS CNAME/A)

---

## 1) Frontend: deploy to Netlify (recommended)

1. Push your repo to GitHub (branch `main`).
2. Create a site on Netlify -> "New site from Git" -> choose this repo and branch.
3. In Netlify site settings -> Build & deploy -> set the following build env vars:
   - `REACT_APP_API_URL` = `https://api.sheconnect.com` (or your backend URL)
4. Set the build command: `npm run build`, publish directory: `build`
5. In Netlify, under Domain Management, set custom domain `www.sheconnect.com` and follow the DNS instructions (add CNAME to `your-site.netlify.app` or add A record as Netlify instructions show).
6. Add Netlify Site ID and a Netlify Personal Access Token (NETLIFY_AUTH_TOKEN) to GitHub Secrets to allow GH Actions based deployment (optional).

Notes:
- Netlify provides HTTPS automatically.
- Update backend CORS to allow `https://www.sheconnect.com`.

## 2) Backend: deploy to Railway (recommended)

1. Sign up at Railway.app and create a new project.
2. Add a Postgres plugin (Railway will provide `DATABASE_URL`).
3. Set environment variables on Railway for the backend service:
   - `DATABASE_URL` (provided by Railway Postgres)
   - `JWT_SECRET` (secure random value)
4. Deploy from GitHub or by connecting to your Dockerfile. Railway can automatically deploy from the repo.
5. Set the public domain or use the Railway-assigned URL (e.g., `https://sheconnect-api.up.railway.app`).
6. In Netlify, set `REACT_APP_API_URL` to your backend URL.

Security & monitoring:
- Use secrets, rotate tokens, enable logging.

## 3) Using GitHub Actions for automated builds

- Frontend deploy (example job) uses `NETLIFY_AUTH_TOKEN` and `NETLIFY_SITE_ID` to run `netlify deploy --prod` (we added a workflow file placeholder in `.github/workflows/netlify_deploy.yml`).
- Backend deploy: either use Railway GitHub integration or push a Docker image to a registry (user provides credentials).

---

If you want, I can:
- Implement the Netlify deploy workflow that uses `NETLIFY_AUTH_TOKEN` and `NETLIFY_SITE_ID` (you'll need to add those as repo secrets), and test it by triggering a push.
- Provide exact DNS records for common providers (Cloudflare / GoDaddy / Route53) for `www.sheconnect.com`.

Tell me which of these you'd like me to implement now, or provide the domain provider and any service tokens you're ready to add as GitHub Secrets and I'll finish the automation steps.

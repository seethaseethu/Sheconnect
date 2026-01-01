SheConnect Backend (FastAPI)

Quick start:

- Create a Python virtualenv and install deps:

```bash
python -m venv .venv
source .venv/bin/activate   # or .venv\\Scripts\\activate on Windows
pip install -r requirements.txt
```

- Copy `.env.example` to `.env` and set `DATABASE_URL`.

- Run the server:

```bash
uvicorn app.main:app --reload --port 8000
```

API docs: http://localhost:8000/docs

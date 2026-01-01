import os
import warnings
from dotenv import load_dotenv

load_dotenv()

# Read DATABASE_URL but if psycopg2 isn't installed and DATABASE_URL points to Postgres,
# fall back to SQLite for local development to avoid runtime import errors on Windows.
_raw_db = os.getenv("DATABASE_URL")
if _raw_db and _raw_db.startswith("postgres"):
	try:
		import psycopg2  # type: ignore
		DATABASE_URL = _raw_db
	except Exception:
		warnings.warn("psycopg2 not available — falling back to local SQLite (dev.db)")
		DATABASE_URL = None
else:
	DATABASE_URL = _raw_db

JWT_SECRET = os.getenv("JWT_SECRET", "change-me")
JWT_ALGORITHM = os.getenv("JWT_ALGORITHM", "HS256")
ACCESS_TOKEN_EXPIRE_MINUTES = int(os.getenv("ACCESS_TOKEN_EXPIRE_MINUTES", "60"))

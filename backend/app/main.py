from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from .routers import auth, users
from .db.session import engine, Base

Base.metadata.create_all(bind=engine)

app = FastAPI(title="SheConnect API")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://localhost:3000", "http://localhost:3001", "https://www.sheconnect.com", "https://sheconnect.com"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


app.include_router(auth.router, prefix="/auth", tags=["auth"])
app.include_router(users.router, prefix="/users", tags=["users"])
app.include_router(__import__('app').routers.sessions.router, prefix="/sessions", tags=["sessions"])

@app.get("/health")
def health():
    return {"status": "ok"}

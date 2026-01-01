from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session
from ..db.session import get_db
from .. import schemas, models, auth, crud

router = APIRouter()

@router.get("/me", response_model=schemas.UserOut)
def read_me(current_user: models.User = Depends(auth.get_current_user)):
    return current_user

@router.get("/services", response_model=list[schemas.ServiceOut])
def list_services(skip: int = 0, limit: int = 20, db: Session = Depends(get_db)):
    return crud.list_services(db, skip=skip, limit=limit)

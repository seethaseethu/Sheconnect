from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from ..db.session import get_db
from .. import auth, crud, schemas

router = APIRouter()

@router.post("/", response_model=schemas.SessionOut)
def book_session(session_in: schemas.SessionCreate, current_user=Depends(auth.get_current_user), db: Session = Depends(get_db)):
    # current_user is models.User
    sess = crud.create_session(db, user_id=current_user.id, session_in=session_in)
    return sess

@router.get("/me", response_model=list[schemas.SessionOut])
def my_sessions(current_user=Depends(auth.get_current_user), db: Session = Depends(get_db)):
    return crud.list_sessions_for_user(db, user_id=current_user.id)

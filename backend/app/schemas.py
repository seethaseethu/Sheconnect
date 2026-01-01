from pydantic import BaseModel, EmailStr
from typing import Optional, List
import datetime

class Token(BaseModel):
    access_token: str
    token_type: str

class UserCreate(BaseModel):
    email: EmailStr
    password: str
    full_name: Optional[str]
    role: Optional[str] = "user"

class UserOut(BaseModel):
    id: int
    email: EmailStr
    full_name: Optional[str]
    role: str

    class Config:
        orm_mode = True

class ExpertCreate(BaseModel):
    bio: Optional[str]
    skills: Optional[str]
    hourly_rate: Optional[float]

class ServiceOut(BaseModel):
    id: int
    expert_id: int
    title: str
    description: Optional[str]
    duration_minutes: int

    class Config:
        orm_mode = True

class SessionCreate(BaseModel):
    expert_id: int
    service_id: Optional[int]
    start_time: datetime.datetime
    mode: Optional[str] = "online"

class SessionOut(BaseModel):
    id: int
    user_id: int
    expert_id: int
    service_id: Optional[int]
    start_time: datetime.datetime
    end_time: Optional[datetime.datetime]
    mode: str
    status: str

    class Config:
        orm_mode = True

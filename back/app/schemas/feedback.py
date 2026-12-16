from pydantic import BaseModel, Field
from typing import Optional
from datetime import datetime


class FeedbackCreate(BaseModel):
    message: str = Field(..., min_length=1, max_length=2000)
    contact: Optional[str] = Field(None, max_length=200)


class FeedbackResponse(BaseModel):
    id: int
    message: str
    contact: Optional[str]
    created_at: datetime
    is_read: bool

    model_config = {"from_attributes": True}
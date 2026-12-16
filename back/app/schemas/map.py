from pydantic import BaseModel
from typing import Optional, List
from datetime import datetime


class MapCreate(BaseModel):
    name: str
    background: Optional[str] = None


class MapUpdate(BaseModel):
    name: str


class MapResponse(BaseModel):
    id: int
    name: str
    background: Optional[str] = None
    created_at: Optional[datetime] = None
    desk_count: int = 0
    label_count: int = 0
    printer_count: int = 0
    model_config = {"from_attributes": True}


class DepartmentCreate(BaseModel):
    name: str

class DepartmentUpdate(BaseModel):
    name: str

class DepartmentResponse(BaseModel):
    id: int
    name: str
    model_config = {"from_attributes": True}


class PositionCreate(BaseModel):
    name: str

class PositionUpdate(BaseModel):
    name: str

class PositionResponse(BaseModel):
    id: int
    name: str
    model_config = {"from_attributes": True}


class PersonInput(BaseModel):
    full_name: str
    short_name: Optional[str] = None
    email: Optional[str] = None
    phone: Optional[str] = None
    position_id: Optional[int] = None
    department_id: Optional[int] = None

class PersonResponse(BaseModel):
    id: int
    full_name: str
    short_name: Optional[str] = None
    email: Optional[str] = None
    phone: Optional[str] = None
    position_id: Optional[int] = None
    department_id: Optional[int] = None
    position: Optional[str] = None
    department: Optional[str] = None
    model_config = {"from_attributes": True}


class DeskCreate(BaseModel):
    x: float
    y: float
    width: float = 120
    height: float = 60
    rotation: float = 0
    persons: List[PersonInput] = []

class DeskUpdate(BaseModel):
    x: float
    y: float
    width: float
    height: float
    rotation: float = 0
    persons: List[PersonInput] = []

class DeskPositionUpdate(BaseModel):
    x: float
    y: float
    rotation: Optional[float] = None 

class DeskResponse(BaseModel):
    id: int
    x: float
    y: float
    width: float
    height: float
    rotation: float
    persons: List[PersonResponse] = []
    model_config = {"from_attributes": True}

class BgSave(BaseModel):
    data: Optional[str] = None 

class BgResponse(BaseModel):
    data: Optional[str] = None


# ── Label schemas ────────────────────────────────────────────────

class LabelCreate(BaseModel):
    text: str = "Надпись"
    x: float
    y: float
    width: float = 120
    height: float = 40
    rotation: float = 0

class LabelUpdate(BaseModel):
    text: str
    x: float
    y: float
    width: float
    height: float
    rotation: float = 0

class LabelPositionUpdate(BaseModel):
    x: float
    y: float
    rotation: Optional[float] = None

class LabelTextUpdate(BaseModel):
    text: str

class LabelResponse(BaseModel):
    id: int
    text: str
    x: float
    y: float
    width: float
    height: float
    rotation: float
    model_config = {"from_attributes": True}
class PrinterCreate(BaseModel):
    name: str = "Принтер"
    location: Optional[str] = None
    ip_address: Optional[str] = None
    x: float
    y: float
    width: float = 50
    height: float = 50
    rotation: float = 0

class PrinterUpdate(BaseModel):
    name: str
    location: Optional[str] = None
    ip_address: Optional[str] = None
    x: float
    y: float
    width: float
    height: float
    rotation: float = 0

class PrinterPositionUpdate(BaseModel):
    x: float
    y: float
    rotation: Optional[float] = None

class PrinterResponse(BaseModel):
    id: int
    name: str
    location: Optional[str] = None
    ip_address: Optional[str] = None
    x: float
    y: float
    width: float
    height: float
    rotation: float
    model_config = {"from_attributes": True}
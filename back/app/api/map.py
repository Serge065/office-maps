from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy.orm import Session
from typing import List

from app.core.database import get_db
from app.core.dependencies import get_current_user, require_admin
from app.models.map import Desk, Person, Department, Position, Setting, Label, Printer
from app.schemas.map import (
    BgSave, BgResponse,
    DeskCreate, DeskUpdate, DeskPositionUpdate, DeskResponse,
    DepartmentCreate, DepartmentUpdate, DepartmentResponse,
    PositionCreate, PositionUpdate, PositionResponse,
    PersonResponse,
    LabelCreate, LabelUpdate, LabelPositionUpdate, LabelTextUpdate, LabelResponse,
    PrinterCreate, PrinterUpdate, PrinterPositionUpdate, PrinterResponse
)

router = APIRouter(prefix="/map", tags=["map"], dependencies=[Depends(get_current_user)])


def _build_person_response(p: Person) -> PersonResponse:
    return PersonResponse(
        id=p.id,
        full_name=p.full_name,
        short_name=p.short_name,
        email=p.email,
        phone=p.phone,
        position_id=p.position_id,
        department_id=p.department_id,
        position=p.position_rel.name if p.position_rel else None,
        department=p.department_rel.name if p.department_rel else None,
    )


def _build_desk_response(desk: Desk) -> DeskResponse:
    return DeskResponse(
        id=desk.id,
        x=desk.x,
        y=desk.y,
        width=desk.width,
        height=desk.height,
        rotation=desk.rotation,
        persons=[_build_person_response(p) for p in desk.persons],
    )


def _sync_persons(db: Session, desk: Desk, persons_input):
    for p in list(desk.persons):
        db.delete(p)
    db.flush()
    for pi in persons_input:
        if not pi.full_name.strip():
            continue
        person = Person(
            desk_id=desk.id,
            full_name=pi.full_name,
            short_name=pi.short_name,
            email=pi.email,
            phone=pi.phone,
            position_id=pi.position_id,
            department_id=pi.department_id,
        )
        db.add(person)

@router.get("/desks", response_model=List[DeskResponse])
def get_desks(db: Session = Depends(get_db)):
    desks = db.query(Desk).all()
    return [_build_desk_response(d) for d in desks]

@router.post("/desks", response_model=DeskResponse, status_code=status.HTTP_201_CREATED)
def create_desk(body: DeskCreate, db: Session = Depends(get_db), _=Depends(require_admin)):
    desk = Desk(
        x=body.x,
        y=body.y,
        width=body.width,
        height=body.height,
        rotation=body.rotation,
    )
    db.add(desk)
    db.flush()
    _sync_persons(db, desk, body.persons)
    db.commit()
    db.refresh(desk)
    return _build_desk_response(desk)

@router.put("/desks/{desk_id}", response_model=DeskResponse)
def update_desk(desk_id: int, body: DeskUpdate, db: Session = Depends(get_db), _=Depends(require_admin)):
    desk = db.query(Desk).filter(Desk.id == desk_id).first()
    if not desk:
        raise HTTPException(status_code=404, detail="Desk not found")
    desk.x = body.x
    desk.y = body.y
    desk.width = body.width
    desk.height = body.height
    desk.rotation = body.rotation
    _sync_persons(db, desk, body.persons)
    db.commit()
    db.refresh(desk)
    return _build_desk_response(desk)

@router.patch("/desks/{desk_id}/position", response_model=DeskResponse)
def update_desk_position(desk_id: int, body: DeskPositionUpdate, db: Session = Depends(get_db), _=Depends(require_admin)):
    desk = db.query(Desk).filter(Desk.id == desk_id).first()
    if not desk:
        raise HTTPException(status_code=404, detail="Desk not found")
    desk.x = body.x
    desk.y = body.y
    if body.rotation is not None:
        desk.rotation = body.rotation
    db.commit()
    db.refresh(desk)
    return _build_desk_response(desk)

@router.delete("/desks/{desk_id}", status_code=status.HTTP_204_NO_CONTENT)
def delete_desk(desk_id: int, db: Session = Depends(get_db), _=Depends(require_admin)):
    desk = db.query(Desk).filter(Desk.id == desk_id).first()
    if not desk:
        raise HTTPException(status_code=404, detail="Desk not found")
    db.delete(desk)
    db.commit()
    return None

@router.get("/departments", response_model=List[DepartmentResponse])
def get_departments(db: Session = Depends(get_db)):
    return db.query(Department).order_by(Department.name).all()

@router.post("/departments", response_model=DepartmentResponse, status_code=status.HTTP_201_CREATED)
def create_department(body: DepartmentCreate, db: Session = Depends(get_db), _=Depends(require_admin)):
    if db.query(Department).filter(Department.name == body.name).first():
        raise HTTPException(status_code=409, detail="Department already exists")
    dep = Department(name=body.name)
    db.add(dep)
    db.commit()
    db.refresh(dep)
    return dep

@router.put("/departments/{dep_id}", response_model=DepartmentResponse)
def update_department(dep_id: int, body: DepartmentUpdate, db: Session = Depends(get_db), _=Depends(require_admin)):
    dep = db.query(Department).filter(Department.id == dep_id).first()
    if not dep:
        raise HTTPException(status_code=404, detail="Department not found")
    dep.name = body.name
    db.commit()
    db.refresh(dep)
    return dep

@router.delete("/departments/{dep_id}", status_code=status.HTTP_204_NO_CONTENT)
def delete_department(dep_id: int, db: Session = Depends(get_db), _=Depends(require_admin)):
    dep = db.query(Department).filter(Department.id == dep_id).first()
    if not dep:
        raise HTTPException(status_code=404, detail="Department not found")
    db.delete(dep)
    db.commit()
    return None

@router.get("/positions", response_model=List[PositionResponse])
def get_positions(db: Session = Depends(get_db)):
    return db.query(Position).order_by(Position.name).all()

@router.post("/positions", response_model=PositionResponse, status_code=status.HTTP_201_CREATED)
def create_position(body: PositionCreate, db: Session = Depends(get_db), _=Depends(require_admin)):
    if db.query(Position).filter(Position.name == body.name).first():
        raise HTTPException(status_code=409, detail="Position already exists")
    pos = Position(name=body.name)
    db.add(pos)
    db.commit()
    db.refresh(pos)
    return pos

@router.put("/positions/{pos_id}", response_model=PositionResponse)
def update_position(pos_id: int, body: PositionUpdate, db: Session = Depends(get_db), _=Depends(require_admin)):
    pos = db.query(Position).filter(Position.id == pos_id).first()
    if not pos:
        raise HTTPException(status_code=404, detail="Position not found")
    pos.name = body.name
    db.commit()
    db.refresh(pos)
    return pos

@router.delete("/positions/{pos_id}", status_code=status.HTTP_204_NO_CONTENT)
def delete_position(pos_id: int, db: Session = Depends(get_db), _=Depends(require_admin)):
    pos = db.query(Position).filter(Position.id == pos_id).first()
    if not pos:
        raise HTTPException(status_code=404, detail="Position not found")
    db.delete(pos)
    db.commit()
    return None

BG_KEY = "floor_bg"

@router.get("/bg", response_model=BgResponse)
def get_bg(db: Session = Depends(get_db)):
    row = db.query(Setting).filter(Setting.key == BG_KEY).first()
    return BgResponse(data=row.value if row else None)

@router.post("/bg", response_model=BgResponse)
def save_bg(body: BgSave, db: Session = Depends(get_db), _=Depends(require_admin)):
    row = db.query(Setting).filter(Setting.key == BG_KEY).first()
    if row:
        row.value = body.data
    else:
        row = Setting(key=BG_KEY, value=body.data)
        db.add(row)
    db.commit()
    return BgResponse(data=row.value)

# ── Labels ───────────────────────────────────────────────────────

@router.get("/labels", response_model=List[LabelResponse])
def get_labels(db: Session = Depends(get_db)):
    return db.query(Label).all()

@router.post("/labels", response_model=LabelResponse, status_code=status.HTTP_201_CREATED)
def create_label(body: LabelCreate, db: Session = Depends(get_db), _=Depends(require_admin)):
    label = Label(
        text=body.text,
        x=body.x,
        y=body.y,
        width=body.width,
        height=body.height,
        rotation=body.rotation,
    )
    db.add(label)
    db.commit()
    db.refresh(label)
    return label

@router.put("/labels/{label_id}", response_model=LabelResponse)
def update_label(label_id: int, body: LabelUpdate, db: Session = Depends(get_db), _=Depends(require_admin)):
    label = db.query(Label).filter(Label.id == label_id).first()
    if not label:
        raise HTTPException(status_code=404, detail="Label not found")
    label.text = body.text
    label.x = body.x
    label.y = body.y
    label.width = body.width
    label.height = body.height
    label.rotation = body.rotation
    db.commit()
    db.refresh(label)
    return label

@router.patch("/labels/{label_id}/position", response_model=LabelResponse)
def update_label_position(label_id: int, body: LabelPositionUpdate, db: Session = Depends(get_db), _=Depends(require_admin)):
    label = db.query(Label).filter(Label.id == label_id).first()
    if not label:
        raise HTTPException(status_code=404, detail="Label not found")
    label.x = body.x
    label.y = body.y
    if body.rotation is not None:
        label.rotation = body.rotation
    db.commit()
    db.refresh(label)
    return label

@router.patch("/labels/{label_id}/text", response_model=LabelResponse)
def update_label_text(label_id: int, body: LabelTextUpdate, db: Session = Depends(get_db), _=Depends(require_admin)):
    label = db.query(Label).filter(Label.id == label_id).first()
    if not label:
        raise HTTPException(status_code=404, detail="Label not found")
    label.text = body.text
    db.commit()
    db.refresh(label)
    return label

@router.delete("/labels/{label_id}", status_code=status.HTTP_204_NO_CONTENT)
def delete_label(label_id: int, db: Session = Depends(get_db), _=Depends(require_admin)):
    label = db.query(Label).filter(Label.id == label_id).first()
    if not label:
        raise HTTPException(status_code=404, detail="Label not found")
    db.delete(label)
    db.commit()
    return None

@router.get("/printers", response_model=List[PrinterResponse])
def get_printers(db: Session = Depends(get_db)):
    return db.query(Printer).all()

@router.post("/printers", response_model=PrinterResponse, status_code=status.HTTP_201_CREATED)
def create_printer(body: PrinterCreate, db: Session = Depends(get_db), _=Depends(require_admin)):
    printer = Printer(
        name=body.name,
        location=body.location,
        ip_address=body.ip_address,
        x=body.x,
        y=body.y,
        width=body.width,
        height=body.height,
        rotation=body.rotation,
    )
    db.add(printer)
    db.commit()
    db.refresh(printer)
    return printer

@router.put("/printers/{printer_id}", response_model=PrinterResponse)
def update_printer(printer_id: int, body: PrinterUpdate, db: Session = Depends(get_db), _=Depends(require_admin)):
    printer = db.query(Printer).filter(Printer.id == printer_id).first()
    if not printer:
        raise HTTPException(status_code=404, detail="Printer not found")
    printer.name = body.name
    printer.location = body.location
    printer.ip_address = body.ip_address
    printer.x = body.x
    printer.y = body.y
    printer.width = body.width
    printer.height = body.height
    printer.rotation = body.rotation
    db.commit()
    db.refresh(printer)
    return printer

@router.patch("/printers/{printer_id}/position", response_model=PrinterResponse)
def update_printer_position(printer_id: int, body: PrinterPositionUpdate, db: Session = Depends(get_db), _=Depends(require_admin)):
    printer = db.query(Printer).filter(Printer.id == printer_id).first()
    if not printer:
        raise HTTPException(status_code=404, detail="Printer not found")
    printer.x = body.x
    printer.y = body.y
    if body.rotation is not None:
        printer.rotation = body.rotation
    db.commit()
    db.refresh(printer)
    return printer

@router.delete("/printers/{printer_id}", status_code=status.HTTP_204_NO_CONTENT)
def delete_printer(printer_id: int, db: Session = Depends(get_db), _=Depends(require_admin)):
    printer = db.query(Printer).filter(Printer.id == printer_id).first()
    if not printer:
        raise HTTPException(status_code=404, detail="Printer not found")
    db.delete(printer)
    db.commit()
    return None
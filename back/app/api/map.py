from fastapi import APIRouter, Depends, HTTPException, status, Query
from sqlalchemy import func
from sqlalchemy.orm import Session
from typing import List

from app.core.database import get_db
from app.core.dependencies import get_current_user, require_admin, require_editor
from app.models.map import OfficeMap, Desk, Person, Department, Position, Label, Printer
from app.schemas.map import (
    MapCreate, MapUpdate, MapResponse,
    BgSave, BgResponse,
    DeskCreate, DeskUpdate, DeskPositionUpdate, DeskResponse,
    DepartmentCreate, DepartmentUpdate, DepartmentResponse,
    PositionCreate, PositionUpdate, PositionResponse,
    PersonResponse,
    LabelCreate, LabelUpdate, LabelPositionUpdate, LabelTextUpdate, LabelResponse,
    PrinterCreate, PrinterUpdate, PrinterPositionUpdate, PrinterResponse
)

router = APIRouter(prefix="/map", tags=["map"], dependencies=[Depends(get_current_user)])


def _get_map_or_404(db: Session, map_id: int) -> OfficeMap:
    office_map = db.query(OfficeMap).filter(OfficeMap.id == map_id).first()
    if not office_map:
        raise HTTPException(status_code=404, detail="Map not found")
    return office_map


def _count_by_map(db: Session, model, map_ids):
    if not map_ids:
        return {}
    rows = (
        db.query(model.map_id, func.count(model.id))
        .filter(model.map_id.in_(map_ids))
        .group_by(model.map_id)
        .all()
    )
    return dict(rows)


def _build_map_responses(db: Session, maps: List[OfficeMap]) -> List[MapResponse]:
    map_ids = [m.id for m in maps]
    desk_counts = _count_by_map(db, Desk, map_ids)
    label_counts = _count_by_map(db, Label, map_ids)
    printer_counts = _count_by_map(db, Printer, map_ids)

    return [
        MapResponse(
            id=m.id,
            name=m.name,
            background=m.background,
            created_at=m.created_at,
            desk_count=desk_counts.get(m.id, 0),
            label_count=label_counts.get(m.id, 0),
            printer_count=printer_counts.get(m.id, 0),
        )
        for m in maps
    ]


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


# ── Maps ─────────────────────────────────────────────────────────

@router.get("/maps", response_model=List[MapResponse])
def get_maps(db: Session = Depends(get_db)):
    maps = db.query(OfficeMap).order_by(OfficeMap.id).all()
    return _build_map_responses(db, maps)


@router.get("/maps/{map_id}", response_model=MapResponse)
def get_map(map_id: int, db: Session = Depends(get_db)):
    office_map = _get_map_or_404(db, map_id)
    return _build_map_responses(db, [office_map])[0]


@router.post("/maps", response_model=MapResponse, status_code=status.HTTP_201_CREATED)
def create_map(body: MapCreate, db: Session = Depends(get_db), _=Depends(require_editor)):
    name = body.name.strip()
    if not name:
        raise HTTPException(status_code=400, detail="Map name is required")
    office_map = OfficeMap(name=name, background=body.background)
    db.add(office_map)
    db.commit()
    db.refresh(office_map)
    return _build_map_responses(db, [office_map])[0]


@router.put("/maps/{map_id}", response_model=MapResponse)
def update_map(map_id: int, body: MapUpdate, db: Session = Depends(get_db), _=Depends(require_editor)):
    office_map = _get_map_or_404(db, map_id)
    name = body.name.strip()
    if not name:
        raise HTTPException(status_code=400, detail="Map name is required")
    office_map.name = name
    db.commit()
    db.refresh(office_map)
    return _build_map_responses(db, [office_map])[0]


@router.delete("/maps/{map_id}", status_code=status.HTTP_204_NO_CONTENT)
def delete_map(map_id: int, db: Session = Depends(get_db), _=Depends(require_editor)):
    office_map = _get_map_or_404(db, map_id)
    db.delete(office_map)
    db.commit()
    return None


# ── Desks ────────────────────────────────────────────────────────

@router.get("/desks", response_model=List[DeskResponse])
def get_desks(map_id: int = Query(...), db: Session = Depends(get_db)):
    _get_map_or_404(db, map_id)
    desks = db.query(Desk).filter(Desk.map_id == map_id).order_by(Desk.id).all()
    return [_build_desk_response(d) for d in desks]


@router.post("/desks", response_model=DeskResponse, status_code=status.HTTP_201_CREATED)
def create_desk(
    body: DeskCreate,
    map_id: int = Query(...),
    db: Session = Depends(get_db),
    _=Depends(require_editor),
):
    _get_map_or_404(db, map_id)
    desk = Desk(
        map_id=map_id,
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
def update_desk(desk_id: int, body: DeskUpdate, db: Session = Depends(get_db), _=Depends(require_editor)):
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
def update_desk_position(desk_id: int, body: DeskPositionUpdate, db: Session = Depends(get_db), _=Depends(require_editor)):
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
def delete_desk(desk_id: int, db: Session = Depends(get_db), _=Depends(require_editor)):
    desk = db.query(Desk).filter(Desk.id == desk_id).first()
    if not desk:
        raise HTTPException(status_code=404, detail="Desk not found")
    db.delete(desk)
    db.commit()
    return None


# ── Departments ──────────────────────────────────────────────────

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


# ── Positions ────────────────────────────────────────────────────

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


# ── Map background ───────────────────────────────────────────────

@router.get("/bg", response_model=BgResponse)
def get_bg(map_id: int = Query(...), db: Session = Depends(get_db)):
    office_map = _get_map_or_404(db, map_id)
    return BgResponse(data=office_map.background)


@router.post("/bg", response_model=BgResponse)
def save_bg(
    body: BgSave,
    map_id: int = Query(...),
    db: Session = Depends(get_db),
    _=Depends(require_editor),
):
    office_map = _get_map_or_404(db, map_id)
    office_map.background = body.data
    db.commit()
    db.refresh(office_map)
    return BgResponse(data=office_map.background)


# ── Labels ───────────────────────────────────────────────────────

@router.get("/labels", response_model=List[LabelResponse])
def get_labels(map_id: int = Query(...), db: Session = Depends(get_db)):
    _get_map_or_404(db, map_id)
    return db.query(Label).filter(Label.map_id == map_id).order_by(Label.id).all()


@router.post("/labels", response_model=LabelResponse, status_code=status.HTTP_201_CREATED)
def create_label(
    body: LabelCreate,
    map_id: int = Query(...),
    db: Session = Depends(get_db),
    _=Depends(require_editor),
):
    _get_map_or_404(db, map_id)
    label = Label(
        map_id=map_id,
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
def update_label(label_id: int, body: LabelUpdate, db: Session = Depends(get_db), _=Depends(require_editor)):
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
def update_label_position(label_id: int, body: LabelPositionUpdate, db: Session = Depends(get_db), _=Depends(require_editor)):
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
def update_label_text(label_id: int, body: LabelTextUpdate, db: Session = Depends(get_db), _=Depends(require_editor)):
    label = db.query(Label).filter(Label.id == label_id).first()
    if not label:
        raise HTTPException(status_code=404, detail="Label not found")
    label.text = body.text
    db.commit()
    db.refresh(label)
    return label


@router.delete("/labels/{label_id}", status_code=status.HTTP_204_NO_CONTENT)
def delete_label(label_id: int, db: Session = Depends(get_db), _=Depends(require_editor)):
    label = db.query(Label).filter(Label.id == label_id).first()
    if not label:
        raise HTTPException(status_code=404, detail="Label not found")
    db.delete(label)
    db.commit()
    return None


# ── Printers ─────────────────────────────────────────────────────

@router.get("/printers", response_model=List[PrinterResponse])
def get_printers(map_id: int = Query(...), db: Session = Depends(get_db)):
    _get_map_or_404(db, map_id)
    return db.query(Printer).filter(Printer.map_id == map_id).order_by(Printer.id).all()


@router.post("/printers", response_model=PrinterResponse, status_code=status.HTTP_201_CREATED)
def create_printer(
    body: PrinterCreate,
    map_id: int = Query(...),
    db: Session = Depends(get_db),
    _=Depends(require_editor),
):
    _get_map_or_404(db, map_id)
    printer = Printer(
        map_id=map_id,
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
def update_printer(printer_id: int, body: PrinterUpdate, db: Session = Depends(get_db), _=Depends(require_editor)):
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
def update_printer_position(printer_id: int, body: PrinterPositionUpdate, db: Session = Depends(get_db), _=Depends(require_editor)):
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
def delete_printer(printer_id: int, db: Session = Depends(get_db), _=Depends(require_editor)):
    printer = db.query(Printer).filter(Printer.id == printer_id).first()
    if not printer:
        raise HTTPException(status_code=404, detail="Printer not found")
    db.delete(printer)
    db.commit()
    return None

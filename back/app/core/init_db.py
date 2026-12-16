from sqlalchemy import inspect, text

from app.core.database import SessionLocal, engine, Base
from app.models.user import User, UserRole
from app.models.map import OfficeMap, Desk, Label, Printer, Setting
from app.services.auth import hash_password

MAP_TABLES = ("desks", "labels", "printers")
MAPS_INITIALIZED_KEY = "maps_initialized"
OLD_BG_KEY = "floor_bg"


def _add_map_columns():
    """Add map_id to tables created before maps became a separate entity."""
    with engine.begin() as conn:
        inspector = inspect(conn)
        existing_tables = set(inspector.get_table_names())
        for table in MAP_TABLES:
            if table not in existing_tables:
                continue
            columns = {c["name"] for c in inspector.get_columns(table)}
            if "map_id" not in columns:
                conn.execute(text(f'ALTER TABLE {table} ADD COLUMN map_id INTEGER'))


def _migrate_maps():
    _add_map_columns()

    db = SessionLocal()
    try:
        initialized = db.query(Setting).filter(Setting.key == MAPS_INITIALIZED_KEY).first()
        if not initialized:
            default_map = db.query(OfficeMap).order_by(OfficeMap.id).first()
            if not default_map:
                bg = db.query(Setting).filter(Setting.key == OLD_BG_KEY).first()
                default_map = OfficeMap(
                    name="Карта офиса",
                    background=bg.value if bg else None,
                )
                db.add(default_map)
                db.flush()

            for model in (Desk, Label, Printer):
                db.query(model).filter(model.map_id.is_(None)).update(
                    {model.map_id: default_map.id},
                    synchronize_session=False,
                )
            db.add(Setting(key=MAPS_INITIALIZED_KEY, value="1"))
            db.commit()
        else:
            # Safety net for data restored from an old backup without map_id values.
            has_orphans = any(
                db.query(model).filter(model.map_id.is_(None)).first()
                for model in (Desk, Label, Printer)
            )
            if has_orphans:
                default_map = db.query(OfficeMap).order_by(OfficeMap.id).first()
                if default_map:
                    for model in (Desk, Label, Printer):
                        db.query(model).filter(model.map_id.is_(None)).update(
                            {model.map_id: default_map.id},
                            synchronize_session=False,
                        )
                    db.commit()
    finally:
        db.close()

    with engine.begin() as conn:
        inspector = inspect(conn)
        for table in MAP_TABLES:
            columns = {c["name"]: c for c in inspector.get_columns(table)}
            column = columns.get("map_id")
            if column and column.get("nullable"):
                conn.execute(text(f'ALTER TABLE {table} ALTER COLUMN map_id SET NOT NULL'))
            conn.execute(text(f'CREATE INDEX IF NOT EXISTS ix_{table}_map_id ON {table} (map_id)'))


def _seed_users():
    db = SessionLocal()
    try:
        if db.query(User).count() > 0:
            return

        admin = User(
            username="admin",
            password_hash=hash_password("12345678"),
            role=UserRole.admin,
        )

        user = User(
            username="user",
            password_hash=hash_password("12345678"),
            role=UserRole.user,
        )

        mod = User(
            username="moderator",
            password_hash=hash_password("12345678"),
            role=UserRole.mod,
        )

        db.add(admin)
        db.add(user)
        db.add(mod)

        db.commit()
    except Exception:
        db.rollback()
    finally:
        db.close()


def init_database():
    Base.metadata.create_all(bind=engine)
    _migrate_maps()
    _seed_users()

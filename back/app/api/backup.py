"""
Backup management API.
Uses pg_dump / psql under the hood — requires them installed in the container.
Backups are stored as .sql files in BACKUP_DIR (default: /app/backups).
"""
import asyncio
import os
import re
import subprocess
from datetime import datetime
from pathlib import Path
from urllib.parse import urlparse

from fastapi import APIRouter, Depends, HTTPException, UploadFile, File, status
from fastapi.responses import FileResponse

from app.config import settings
from app.core.dependencies import get_current_user

router = APIRouter(prefix="/backup", tags=["backup"])

BACKUP_DIR = Path(os.getenv("BACKUP_DIR", "/app/backups"))
BACKUP_DIR.mkdir(parents=True, exist_ok=True)


def _parse_dsn(url: str) -> dict:
    p = urlparse(url)
    return {
        "PGHOST": p.hostname or "localhost",
        "PGPORT": str(p.port or 5432),
        "PGUSER": p.username or "postgres",
        "PGPASSWORD": p.password or "",
        "PGDATABASE": p.path.lstrip("/"),
    }


def _pg_env() -> dict:
    return {**os.environ, **_parse_dsn(settings.DATABASE_URL)}


def _dbname() -> str:
    return urlparse(settings.DATABASE_URL).path.lstrip("/")

_SKIP_PREFIXES = (
    "CREATE DATABASE ",
    "DROP DATABASE ",
    "\\connect ",
    "ALTER DATABASE ",
    "\\restrict ",
    "\\unrestrict ",

    "DROP TABLE ",
    "DROP SEQUENCE ",
    "DROP VIEW ",
    "DROP MATERIALIZED VIEW ",
    "DROP FUNCTION ",
    "DROP PROCEDURE ",
    "DROP TRIGGER ",
    "DROP INDEX ",
    "DROP TYPE ",
    "DROP DOMAIN ",
    "DROP AGGREGATE ",
    "DROP OPERATOR ",
    "DROP EXTENSION ",
)


def _patch_sql(sql: str) -> str:
    """
    Removes commands that interfere with restoring into an existing DB.
    Strips psql meta-commands and DROP statements added by pg_dump --clean.
    """
    out = []
    for line in sql.splitlines(keepends=True):
        stripped = line.lstrip()
        if any(stripped.startswith(prefix) for prefix in _SKIP_PREFIXES):
            continue
        out.append(line)
    return "".join(out)


def _reset_database() -> None:
    """
    Terminates all other connections to the DB, then drops and recreates
    the public schema. Runs synchronously — call via run_in_executor.
    """
    db_user = _parse_dsn(settings.DATABASE_URL)["PGUSER"]
    dbname = _dbname()



    terminate_sql = (
        f"SELECT pg_terminate_backend(pid) "
        f"FROM pg_stat_activity "
        f"WHERE datname = '{dbname}' AND pid <> pg_backend_pid();"
    )


    reset_sql = (
        "DROP SCHEMA public CASCADE; "
        "CREATE SCHEMA public; "
        f"GRANT ALL ON SCHEMA public TO {db_user}; "
        "GRANT ALL ON SCHEMA public TO public;"
    )

    for sql in (terminate_sql, reset_sql):
        result = subprocess.run(
            ["psql", "--no-password", "-v", "ON_ERROR_STOP=1",
             "-d", dbname, "-c", sql],
            env=_pg_env(),
            capture_output=True,
            text=True,
        )
        if result.returncode != 0:
            raise RuntimeError(f"reset failed:\nstdout: {result.stdout[:1000]}\nstderr: {result.stderr[:1000]}")


def _run_psql(filepath: Path) -> subprocess.CompletedProcess:
    return subprocess.run(
        ["psql", "--no-password", "-v", "ON_ERROR_STOP=1",
         "-d", _dbname(), "-f", str(filepath)],
        env=_pg_env(),
        capture_output=True,
        text=True,
    )


def _do_restore(filepath: Path) -> dict:
    """
    Full restore in one call — runs in a thread pool executor so that
    client disconnect (asyncio cancellation) does not interrupt subprocess.
    """
    _reset_database()
    result = _run_psql(filepath)
    if result.returncode != 0:
        raise RuntimeError(result.stdout[-3000:] + "\n" + result.stderr[-3000:])

    # Older backups don't contain the maps table / map_id columns.
    # Bring the restored schema up to date before the app starts using it.
    from app.core.init_db import init_database
    try:
        init_database()
    except Exception as e:
        raise RuntimeError(f"Database restored, but schema migration failed: {e}")

    return {"detail": f"Restored from {filepath.name}"}


def _list_backups() -> list[dict]:
    backups = []
    for f in sorted(BACKUP_DIR.glob("*.sql"), reverse=True):
        stat = f.stat()
        backups.append({
            "name": f.name,
            "size": stat.st_size,
            "created_at": datetime.fromtimestamp(stat.st_mtime).isoformat(timespec="seconds"),
        })
    return backups


@router.get("")
def list_backups(_=Depends(get_current_user)):
    return _list_backups()


@router.post("", status_code=status.HTTP_201_CREATED)
def create_backup(_=Depends(get_current_user)):
    ts = datetime.now().strftime("%Y%m%d_%H%M%S")
    filename = f"backup_{ts}.sql"
    filepath = BACKUP_DIR / filename

    result = subprocess.run(
        ["pg_dump", "--no-password", "--format=plain", "-d", _dbname()],
        env=_pg_env(),
        capture_output=True,
        text=True,
    )
    if result.returncode != 0:
        raise HTTPException(status_code=500, detail=f"pg_dump failed: {result.stderr[:500]}")

    filepath.write_text(_patch_sql(result.stdout), encoding="utf-8")
    stat = filepath.stat()
    return {
        "name": filename,
        "size": stat.st_size,
        "created_at": datetime.fromtimestamp(stat.st_mtime).isoformat(timespec="seconds"),
    }


@router.get("/download/{name}")
def download_backup(name: str, _=Depends(get_current_user)):
    if not re.fullmatch(r"[\w\-]+\.sql", name):
        raise HTTPException(status_code=400, detail="Invalid backup name")
    filepath = BACKUP_DIR / name
    if not filepath.exists():
        raise HTTPException(status_code=404, detail="Backup not found")
    return FileResponse(path=str(filepath), media_type="application/octet-stream", filename=name)


@router.post("/restore/{name}")
async def restore_backup(name: str, _=Depends(get_current_user)):
    if not re.fullmatch(r"[\w\-]+\.sql", name):
        raise HTTPException(status_code=400, detail="Invalid backup name")
    filepath = BACKUP_DIR / name
    if not filepath.exists():
        raise HTTPException(status_code=404, detail="Backup not found")

    try:
        result = await asyncio.shield(
            asyncio.get_event_loop().run_in_executor(None, _do_restore, filepath)
        )
        return result
    except asyncio.CancelledError:
        return {"detail": f"Restore of {name} is running in background"}
    except RuntimeError as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.post("/import", status_code=status.HTTP_201_CREATED)
async def import_backup(file: UploadFile = File(...), _=Depends(get_current_user)):
    if not file.filename.endswith(".sql"):
        raise HTTPException(status_code=400, detail="Only .sql files are accepted")

    content = await file.read()
    try:
        sql_text = content.decode("utf-8", errors="replace")
    except Exception as e:
        raise HTTPException(status_code=400, detail=str(e))

    sql_text = _patch_sql(sql_text)

    ts = datetime.now().strftime("%Y%m%d_%H%M%S")
    safe_name = re.sub(r"[^\w\-.]", "_", file.filename)
    filename = f"import_{ts}_{safe_name}"
    filepath = BACKUP_DIR / filename
    filepath.write_bytes(sql_text.encode("utf-8"))

    try:
        await asyncio.shield(
            asyncio.get_event_loop().run_in_executor(None, _do_restore, filepath)
        )
        stat = filepath.stat()
        return {
            "name": filename,
            "size": stat.st_size,
            "created_at": datetime.fromtimestamp(stat.st_mtime).isoformat(timespec="seconds"),
        }
    except asyncio.CancelledError:
        return {"name": filename, "detail": "Import is running in background"}
    except RuntimeError as e:
        filepath.unlink(missing_ok=True)
        raise HTTPException(status_code=500, detail=str(e))


@router.delete("/{name}", status_code=status.HTTP_204_NO_CONTENT)
def delete_backup(name: str, _=Depends(get_current_user)):
    if not re.fullmatch(r"[\w\-]+\.sql", name):
        raise HTTPException(status_code=400, detail="Invalid backup name")
    filepath = BACKUP_DIR / name
    if not filepath.exists():
        raise HTTPException(status_code=404, detail="Backup not found")
    filepath.unlink()
    return None
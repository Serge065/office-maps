from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy.orm import Session
from typing import List

from app.core.database import get_db
from app.core.dependencies import get_current_user
from app.models.feedback import FeedbackReport
from app.schemas.feedback import FeedbackCreate, FeedbackResponse

router = APIRouter(prefix="/feedback", tags=["feedback"])


@router.post("", response_model=FeedbackResponse, status_code=status.HTTP_201_CREATED)
def create_report(body: FeedbackCreate, db: Session = Depends(get_db)):
    """Публичный эндпоинт — любой может отправить сообщение об ошибке."""
    report = FeedbackReport(
        message=body.message,
        contact=body.contact or None,
    )
    db.add(report)
    db.commit()
    db.refresh(report)
    return report


@router.get("", response_model=List[FeedbackResponse])
def list_reports(
    skip: int = 0,
    limit: int = 100,
    db: Session = Depends(get_db),
    _=Depends(get_current_user),
):
    """Только для авторизованных — список всех сообщений, новые первыми."""
    return (
        db.query(FeedbackReport)
        .order_by(FeedbackReport.created_at.desc())
        .offset(skip)
        .limit(limit)
        .all()
    )


@router.patch("/{report_id}/read", response_model=FeedbackResponse)
def mark_read(
    report_id: int,
    db: Session = Depends(get_db),
    _=Depends(get_current_user),
):
    """Пометить сообщение как прочитанное."""
    report = db.query(FeedbackReport).filter(FeedbackReport.id == report_id).first()
    if not report:
        raise HTTPException(status_code=404, detail="Report not found")
    report.is_read = True
    db.commit()
    db.refresh(report)
    return report


@router.delete("/{report_id}", status_code=status.HTTP_204_NO_CONTENT)
def delete_report(
    report_id: int,
    db: Session = Depends(get_db),
    _=Depends(get_current_user),
):
    """Удалить сообщение."""
    report = db.query(FeedbackReport).filter(FeedbackReport.id == report_id).first()
    if not report:
        raise HTTPException(status_code=404, detail="Report not found")
    db.delete(report)
    db.commit()
    return None
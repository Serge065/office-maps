from sqlalchemy import Column, Integer, String, Text, DateTime, Boolean
from datetime import datetime, timezone

from app.core.database import Base


class FeedbackReport(Base):
    """Сообщения об ошибках от пользователей."""
    __tablename__ = "feedback_reports"

    id = Column(Integer, primary_key=True, index=True, autoincrement=True)
    message = Column(Text, nullable=False)
    contact = Column(String(200), nullable=True)   # email/телефон (необязательно)
    created_at = Column(
        DateTime(timezone=True),
        nullable=False,
        default=lambda: datetime.now(timezone.utc),
    )
    is_read = Column(Boolean, nullable=False, default=False)
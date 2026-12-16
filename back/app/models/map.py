from sqlalchemy import Column, Integer, String, Float, ForeignKey, Text
from sqlalchemy import UniqueConstraint
from sqlalchemy.orm import relationship

from app.core.database import Base


class Department(Base):
    __tablename__ = "departments"

    id = Column(Integer, primary_key=True, index=True, autoincrement=True)
    name = Column(String(200), unique=True, nullable=False)

    persons = relationship("Person", back_populates="department_rel")


class Position(Base):
    __tablename__ = "positions"

    id = Column(Integer, primary_key=True, index=True, autoincrement=True)
    name = Column(String(200), unique=True, nullable=False)

    persons = relationship("Person", back_populates="position_rel")


class Desk(Base):
    __tablename__ = "desks"

    id = Column(Integer, primary_key=True, index=True, autoincrement=True)
    x = Column(Float, nullable=False, default=100)
    y = Column(Float, nullable=False, default=100)
    width = Column(Float, nullable=False, default=120)
    height = Column(Float, nullable=False, default=60)
    rotation = Column(Float, nullable=False, default=0)

    persons = relationship("Person", back_populates="desk", cascade="all, delete-orphan")


class Person(Base):
    __tablename__ = "persons"

    id = Column(Integer, primary_key=True, index=True, autoincrement=True)
    desk_id = Column(Integer, ForeignKey("desks.id", ondelete="CASCADE"), nullable=False)
    full_name = Column(String(150), nullable=False)
    short_name = Column(String(50), nullable=True)
    email = Column(String(150), nullable=True)
    phone = Column(String(30), nullable=True)

    position_id = Column(Integer, ForeignKey("positions.id", ondelete="SET NULL"), nullable=True)
    department_id = Column(Integer, ForeignKey("departments.id", ondelete="SET NULL"), nullable=True)

    desk = relationship("Desk", back_populates="persons")
    position_rel = relationship("Position", back_populates="persons")
    department_rel = relationship("Department", back_populates="persons")


class Label(Base):
    __tablename__ = "labels"

    id = Column(Integer, primary_key=True, index=True, autoincrement=True)
    text = Column(String(500), nullable=False, default="Надпись")
    x = Column(Float, nullable=False, default=100)
    y = Column(Float, nullable=False, default=100)
    width = Column(Float, nullable=False, default=120)
    height = Column(Float, nullable=False, default=40)
    rotation = Column(Float, nullable=False, default=0)
    
class Printer(Base):
    __tablename__ = "printers"

    id = Column(Integer, primary_key=True, index=True, autoincrement=True)
    name = Column(String(150), nullable=False, default="Принтер")
    location = Column(String(300), nullable=True)
    ip_address = Column(String(50), nullable=True)
    x = Column(Float, nullable=False, default=100)
    y = Column(Float, nullable=False, default=100)
    width = Column(Float, nullable=False, default=50)
    height = Column(Float, nullable=False, default=50)
    rotation = Column(Float, nullable=False, default=0)

class Setting(Base):
    __tablename__ = "settings"

    id = Column(Integer, primary_key=True, index=True, autoincrement=True)
    key = Column(String(100), unique=True, nullable=False, index=True)
    value = Column(Text, nullable=True)
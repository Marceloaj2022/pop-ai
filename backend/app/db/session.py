from sqlmodel import SQLModel, create_engine, Session
from app.core.config import settings

engine = create_engine(
    settings.DATABASE_URL, 
    connect_args={"check_same_thread": False}  # Necessário para SQLite em multi-thread
)

def create_db_and_tables():
    from app.db.models import POP  # Certificar que o modelo está importado para a criação
    SQLModel.metadata.create_all(engine)

def get_session():
    with Session(engine) as session:
        yield session

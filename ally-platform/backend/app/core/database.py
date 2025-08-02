"""
Database configuration and connection
"""

from sqlalchemy import create_engine, MetaData
from sqlalchemy.ext.declarative import declarative_base
from sqlalchemy.orm import sessionmaker, Session
from typing import Generator
import asyncio
from urllib.parse import quote_plus

from app.core.config import settings
from app.core.logging import logger


# Build proper database URL with escaped password
def build_database_url():
    """Build database URL with properly escaped password"""
    password = quote_plus(settings.DB_PASSWORD)
    return f"mysql://{settings.DB_USER}:{password}@{settings.DB_HOST}:{settings.DB_PORT}/{settings.DB_NAME}"


# SQLAlchemy setup
engine = create_engine(
    build_database_url(),
    pool_pre_ping=True,
    pool_recycle=300,
    echo=settings.DEBUG
)

SessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)

Base = declarative_base()
metadata = MetaData()


async def init_db() -> None:
    """Initialize database"""
    try:
        # Skip database connection if in development mode without MySQL running
        if settings.ENVIRONMENT == "development":
            logger.info("Development mode - skipping database connection")
            return
        
        # Test connection
        with engine.connect() as conn:
            conn.execute("SELECT 1")
        logger.info("Database connection successful")
        
        # Create tables
        Base.metadata.create_all(bind=engine)
        logger.info("Database tables created/verified")
        
    except Exception as e:
        logger.error(f"Database initialization failed: {e}")
        if settings.ENVIRONMENT == "production":
            raise
        else:
            logger.warning("Continuing without database in development mode")


def get_db() -> Generator[Session, None, None]:
    """Get database session"""
    db = SessionLocal()
    try:
        yield db
    except Exception as e:
        logger.error(f"Database session error: {e}")
        db.rollback()
        raise
    finally:
        db.close()


class DatabaseManager:
    """Database manager for manual operations"""
    
    @staticmethod
    def get_session() -> Session:
        """Get a new database session"""
        return SessionLocal()
    
    @staticmethod
    def close_session(session: Session) -> None:
        """Close database session"""
        session.close()
    
    @staticmethod
    def execute_query(query: str) -> None:
        """Execute raw SQL query"""
        with engine.connect() as conn:
            conn.execute(query)
            conn.commit()

"""
Application configuration settings
"""

from pydantic_settings import BaseSettings
from typing import List, Optional
from datetime import datetime
import os


class Settings(BaseSettings):
    """Application settings"""
    
    # Application
    APP_NAME: str = "ALLY AI Platform"
    APP_DESCRIPTION: str = "Your AI Assistant Platform"
    API_HOST: str = "0.0.0.0"
    API_PORT: int = 8000
    API_RELOAD: bool = True
    DEBUG: bool = True
    
    # Environment
    ENVIRONMENT: str = "development"
    
    # Database
    DATABASE_URL: str = "mysql://root:123@456@localhost:3306/psrapp"
    DB_HOST: str = "localhost"
    DB_PORT: int = 3306
    DB_NAME: str = "psrapp"
    DB_USER: str = "root"
    DB_PASSWORD: str = "123@456"
    
    # Redis
    REDIS_URL: str = "redis://localhost:6379"
    REDIS_HOST: str = "localhost"
    REDIS_PORT: int = 6379
    REDIS_PASSWORD: Optional[str] = None
    REDIS_DB: int = 0
    
    # AI Configuration
    GOOGLE_API_KEY: str = ""
    GEMINI_MODEL: str = "gemini-2.5-flash-lite"
    WEAVIATE_URL: str = ""
    WEAVIATE_API_KEY: str = ""
    
    # Security
    JWT_SECRET_KEY: str = "your-super-secret-jwt-key-change-this-in-production"
    JWT_ALGORITHM: str = "HS256"
    JWT_ACCESS_TOKEN_EXPIRE_MINUTES: int = 30
    JWT_REFRESH_TOKEN_EXPIRE_DAYS: int = 7
    SESSION_SECRET: str = "your-session-secret-change-this-in-production"
    
    # CORS
    CORS_ORIGINS: List[str] = [
        "http://localhost:3000",
        "http://127.0.0.1:3000",
        "http://localhost",
        "http://127.0.0.1"
    ]
    ALLOWED_HOSTS: List[str] = ["*"]
    
    # Email
    SMTP_HOST: str = "smtp.gmail.com"
    SMTP_PORT: int = 587
    SMTP_USERNAME: str = ""
    SMTP_PASSWORD: str = ""
    SMTP_USE_TLS: bool = True
    
    # File Upload
    MAX_FILE_SIZE: int = 10485760  # 10MB
    ALLOWED_FILE_TYPES: List[str] = [".pdf", ".txt", ".docx", ".md"]
    
    # Rate Limiting
    RATE_LIMIT_REQUESTS: int = 100
    RATE_LIMIT_WINDOW: int = 60
    
    # Logging
    LOG_LEVEL: str = "INFO"
    LOG_FORMAT: str = "detailed"
    
    # Branding
    BRAND_NAME: str = "ALLY"
    BRAND_LOGO_URL: str = "/logo.png"
    BRAND_FAVICON_URL: str = "/favicon.ico"
    BRAND_PRIMARY_COLOR: str = "#1976d2"
    BRAND_SECONDARY_COLOR: str = "#dc004e"
    BRAND_BACKGROUND_COLOR: str = "#ffffff"
    
    # Contact
    SUPPORT_EMAIL: str = "support@ally-platform.com"
    COMPANY_NAME: str = "ALLY Technologies"
    COMPANY_WEBSITE: str = "https://ally-platform.com"
    
    class Config:
        env_file = ".env"
        case_sensitive = True
    
    def get_current_timestamp(self) -> str:
        """Get current timestamp in ISO format"""
        return datetime.utcnow().isoformat()
    
    @property
    def is_production(self) -> bool:
        """Check if environment is production"""
        return self.ENVIRONMENT.lower() == "production"
    
    @property
    def database_url_sync(self) -> str:
        """Get synchronous database URL"""
        return self.DATABASE_URL
    
    @property
    def database_url_async(self) -> str:
        """Get asynchronous database URL"""
        return self.DATABASE_URL.replace("mysql://", "mysql+asyncmy://")


# Create settings instance
settings = Settings()

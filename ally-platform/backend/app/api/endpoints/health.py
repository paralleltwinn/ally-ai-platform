"""
Health check endpoints
"""

from fastapi import APIRouter, Depends
from typing import Dict, Any
from app.core.redis_client import get_redis, RedisClient
from app.core.config import settings

router = APIRouter()


@router.get("/")
async def health_check() -> Dict[str, Any]:
    """Basic health check"""
    return {
        "status": "healthy",
        "service": "ALLY AI Platform API",
        "version": "1.0.0",
        "timestamp": settings.get_current_timestamp()
    }


@router.get("/detailed")
async def detailed_health_check(redis: RedisClient = Depends(get_redis)) -> Dict[str, Any]:
    """Detailed health check with dependency status"""
    
    # Check Redis
    redis_status = "connected"
    try:
        await redis.redis.ping()
    except Exception:
        redis_status = "disconnected"
    
    # Check database (add database check here)
    database_status = "connected"  # Placeholder
    
    return {
        "status": "healthy" if redis_status == "connected" and database_status == "connected" else "unhealthy",
        "service": "ALLY AI Platform API",
        "version": "1.0.0",
        "dependencies": {
            "redis": redis_status,
            "database": database_status,
            "weaviate": "not_checked",  # Add Weaviate check later
            "gemini": "not_checked"     # Add Gemini check later
        },
        "timestamp": settings.get_current_timestamp()
    }

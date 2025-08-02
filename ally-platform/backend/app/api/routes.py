"""
API routes configuration
"""

from fastapi import APIRouter
from app.api.endpoints import auth, chat, health, users


api_router = APIRouter(prefix="/api/v1")

# Include route modules
api_router.include_router(health.router, prefix="/health", tags=["health"])
api_router.include_router(auth.router, prefix="/auth", tags=["authentication"])
api_router.include_router(users.router, prefix="/users", tags=["users"])
api_router.include_router(chat.router, prefix="/chat", tags=["chat"])

"""
Redis client configuration
"""

import redis.asyncio as redis
from typing import Optional, Any
import json
import pickle
import asyncio

from app.core.config import settings
from app.core.logging import logger


class RedisClient:
    """Redis client wrapper"""
    
    def __init__(self):
        self.redis: Optional[redis.Redis] = None
    
    async def connect(self) -> None:
        """Connect to Redis"""
        try:
            self.redis = redis.from_url(
                settings.REDIS_URL,
                encoding="utf-8",
                decode_responses=True,
                socket_connect_timeout=2,
                socket_timeout=2
            )
            await asyncio.wait_for(self.redis.ping(), timeout=2.0)
            logger.info("Redis connection successful")
        except Exception as e:
            logger.error(f"Redis connection failed: {e}")
            self.redis = None
            raise
    
    async def disconnect(self) -> None:
        """Disconnect from Redis"""
        if self.redis:
            await self.redis.close()
    
    async def set(self, key: str, value: Any, expire: Optional[int] = None) -> bool:
        """Set a value in Redis"""
        try:
            if isinstance(value, (dict, list)):
                value = json.dumps(value)
            elif not isinstance(value, str):
                value = str(value)
            
            result = await self.redis.set(key, value, ex=expire)
            return result
        except Exception as e:
            logger.error(f"Redis set error: {e}")
            return False
    
    async def get(self, key: str) -> Optional[str]:
        """Get a value from Redis"""
        try:
            return await self.redis.get(key)
        except Exception as e:
            logger.error(f"Redis get error: {e}")
            return None
    
    async def get_json(self, key: str) -> Optional[Any]:
        """Get a JSON value from Redis"""
        try:
            value = await self.get(key)
            if value:
                return json.loads(value)
            return None
        except Exception as e:
            logger.error(f"Redis get_json error: {e}")
            return None
    
    async def delete(self, key: str) -> bool:
        """Delete a key from Redis"""
        try:
            result = await self.redis.delete(key)
            return bool(result)
        except Exception as e:
            logger.error(f"Redis delete error: {e}")
            return False
    
    async def exists(self, key: str) -> bool:
        """Check if key exists in Redis"""
        try:
            result = await self.redis.exists(key)
            return bool(result)
        except Exception as e:
            logger.error(f"Redis exists error: {e}")
            return False
    
    async def expire(self, key: str, seconds: int) -> bool:
        """Set expiration for a key"""
        try:
            result = await self.redis.expire(key, seconds)
            return bool(result)
        except Exception as e:
            logger.error(f"Redis expire error: {e}")
            return False
    
    async def flushdb(self) -> bool:
        """Flush all keys in current database"""
        try:
            await self.redis.flushdb()
            return True
        except Exception as e:
            logger.error(f"Redis flushdb error: {e}")
            return False


# Create Redis client instance
redis_client = RedisClient()


async def init_redis() -> None:
    """Initialize Redis connection"""
    try:
        await redis_client.connect()
    except Exception as e:
        logger.error(f"Redis connection failed: {e}")
        # Don't raise in development mode
        from app.core.config import settings
        if settings.ENVIRONMENT == "production":
            raise
        else:
            logger.warning("Continuing without Redis in development mode")


async def get_redis() -> RedisClient:
    """Get Redis client dependency"""
    return redis_client

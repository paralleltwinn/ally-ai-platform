@echo off
REM ALLY AI Platform Development Setup Script for Windows

echo 🚀 Setting up ALLY AI Platform development environment...

REM Check if Docker is running
docker info >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Docker is not running. Please start Docker and try again.
    exit /b 1
)

REM Check if Docker Compose is available
where docker-compose >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Docker Compose is not installed. Please install Docker Compose and try again.
    exit /b 1
)

REM Create .env file if it doesn't exist
if not exist .env (
    echo 📝 Creating .env file...
    copy .env.example .env
    echo ✅ .env file created. Please update it with your actual configuration values.
) else (
    echo ✅ .env file already exists.
)

REM Build and start containers
echo 🏗️ Building and starting Docker containers...
docker-compose build
docker-compose up -d

echo ⏳ Waiting for services to start...
timeout /t 10 /nobreak >nul

REM Check service health
echo 🔍 Checking service health...

REM Check MySQL
docker-compose exec mysql mysqladmin ping -h"localhost" --silent >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ MySQL is running
) else (
    echo ⚠️ MySQL is not responding
)

REM Check Redis
docker-compose exec redis redis-cli ping >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Redis is running
) else (
    echo ⚠️ Redis is not responding
)

REM Check Backend
curl -f http://localhost:8000/health >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Backend API is running
) else (
    echo ⚠️ Backend API is not responding
)

REM Check Frontend
curl -f http://localhost:3000 >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Frontend is running
) else (
    echo ⚠️ Frontend is not responding
)

echo.
echo 🎉 ALLY AI Platform development environment setup complete!
echo.
echo 📊 Service URLs:
echo    Frontend:  http://localhost:3000
echo    Backend:   http://localhost:8000
echo    API Docs:  http://localhost:8000/docs
echo    MySQL:     localhost:3306
echo    Redis:     localhost:6379
echo.
echo 📝 Next steps:
echo    1. Update .env file with your actual configuration
echo    2. Run 'docker-compose logs -f' to view logs
echo    3. Run 'docker-compose down' to stop services
echo.

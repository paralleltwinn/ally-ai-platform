#!/bin/bash

# ALLY AI Platform Development Setup Script

echo "🚀 Setting up ALLY AI Platform development environment..."

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker is not running. Please start Docker and try again."
    exit 1
fi

# Check if Docker Compose is available
if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose is not installed. Please install Docker Compose and try again."
    exit 1
fi

# Create .env file if it doesn't exist
if [ ! -f .env ]; then
    echo "📝 Creating .env file..."
    cp .env.example .env
    echo "✅ .env file created. Please update it with your actual configuration values."
else
    echo "✅ .env file already exists."
fi

# Build and start containers
echo "🏗️ Building and starting Docker containers..."
docker-compose build
docker-compose up -d

echo "⏳ Waiting for services to start..."
sleep 10

# Check service health
echo "🔍 Checking service health..."

# Check MySQL
if docker-compose exec mysql mysqladmin ping -h"localhost" --silent; then
    echo "✅ MySQL is running"
else
    echo "⚠️ MySQL is not responding"
fi

# Check Redis
if docker-compose exec redis redis-cli ping > /dev/null 2>&1; then
    echo "✅ Redis is running"
else
    echo "⚠️ Redis is not responding"
fi

# Check Backend
if curl -f http://localhost:8000/health > /dev/null 2>&1; then
    echo "✅ Backend API is running"
else
    echo "⚠️ Backend API is not responding"
fi

# Check Frontend
if curl -f http://localhost:3000 > /dev/null 2>&1; then
    echo "✅ Frontend is running"
else
    echo "⚠️ Frontend is not responding"
fi

echo ""
echo "🎉 ALLY AI Platform development environment setup complete!"
echo ""
echo "📊 Service URLs:"
echo "   Frontend:  http://localhost:3000"
echo "   Backend:   http://localhost:8000"
echo "   API Docs:  http://localhost:8000/docs"
echo "   MySQL:     localhost:3306"
echo "   Redis:     localhost:6379"
echo ""
echo "📝 Next steps:"
echo "   1. Update .env file with your actual configuration"
echo "   2. Run 'docker-compose logs -f' to view logs"
echo "   3. Run 'docker-compose down' to stop services"
echo ""

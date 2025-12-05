#!/bin/bash

# Bharat Fasal Mitra - Startup Script
echo "🌾 Starting Bharat Fasal Mitra - Smart Agriculture Platform"
echo "=========================================================="

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first."
    echo "Visit: https://docs.docker.com/get-docker/"
    exit 1
fi

# Check if Docker Compose is installed
if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose is not installed. Please install Docker Compose first."
    echo "Visit: https://docs.docker.com/compose/install/"
    exit 1
fi

# Create necessary directories
echo "📁 Creating necessary directories..."
mkdir -p backend/logs
mkdir -p backend/uploads
mkdir -p nginx/ssl

# Set permissions
echo "🔐 Setting permissions..."
chmod +x backend/scripts/*.js
chmod 755 backend/logs
chmod 755 backend/uploads

# Check if .env file exists
if [ ! -f backend/.env ]; then
    echo "⚠️  .env file not found. Creating from template..."
    if [ -f backend/.env.example ]; then
        cp backend/.env.example backend/.env
        echo "✅ Created .env file from template"
        echo "⚠️  Please update backend/.env with your actual configuration values"
    else
        echo "❌ .env.example file not found. Please create .env file manually."
        exit 1
    fi
fi

# Build and start services
echo "🏗️  Building and starting services..."
docker-compose down --remove-orphans
docker-compose build --no-cache
docker-compose up -d

# Wait for services to be ready
echo "⏳ Waiting for services to be ready..."
sleep 30

# Check service health
echo "🔍 Checking service health..."

# Check MongoDB
if docker-compose exec -T mongodb mongosh --eval "db.runCommand('ping')" &> /dev/null; then
    echo "✅ MongoDB is running"
else
    echo "❌ MongoDB is not responding"
fi

# Check Backend
if curl -f http://localhost:5000/health &> /dev/null; then
    echo "✅ Backend API is running"
else
    echo "❌ Backend API is not responding"
fi

# Check Frontend
if curl -f http://localhost:5173 &> /dev/null; then
    echo "✅ Frontend is running"
else
    echo "❌ Frontend is not responding"
fi

# Check Nginx
if curl -f http://localhost &> /dev/null; then
    echo "✅ Nginx is running"
else
    echo "❌ Nginx is not responding"
fi

echo ""
echo "🎉 Bharat Fasal Mitra is now running!"
echo ""
echo "📱 Access the application:"
echo "   Frontend: http://localhost"
echo "   Backend API: http://localhost:5000"
echo "   API Documentation: http://localhost:5000/api-docs"
echo ""
echo "🔧 Management commands:"
echo "   View logs: docker-compose logs -f"
echo "   Stop services: docker-compose down"
echo "   Restart services: docker-compose restart"
echo "   Update services: docker-compose pull && docker-compose up -d"
echo ""
echo "📊 Sample accounts (if seeded):"
echo "   Farmer: rajesh@example.com / password123"
echo "   Expert: priya@example.com / password123"
echo "   Admin: admin@bharatfasalmitra.com / admin123"
echo ""
echo "🌱 Happy Farming with Bharat Fasal Mitra!"



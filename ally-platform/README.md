# ALLY AI Platform

A comprehensive, white-label AI platform that replicates ChatGPT/Perplexity.ai UX/UI experience while being fully customizable for different clients.

## 🚀 Features

- **Modern UI/UX**: Material Design 3 with Tailwind CSS
- **AI-Powered Chat**: Gemini 2.5 Flash Lite integration
- **Vector Search**: Weaviate knowledge base
- **Real-time Performance**: Redis caching
- **White-label Ready**: Complete branding customization
- **Production Ready**: Docker containerization

## 🛠 Technology Stack

- **Frontend**: Next.js 14+ with TypeScript
- **Backend**: FastAPI with Python 3.11+
- **Database**: MySQL 8.0+
- **Vector Database**: Weaviate
- **AI Model**: Gemini 2.5 Flash Lite
- **Cache**: Redis
- **Styling**: Tailwind CSS with Material Design 3
- **Containerization**: Docker & Docker Compose

## 📁 Project Structure

```
ally-platform/
├── frontend/           # Next.js application
├── backend/           # FastAPI application
├── docker/           # Docker configurations
├── docs/             # Documentation
├── scripts/          # Deployment and utility scripts
├── tests/            # E2E and integration tests
├── config/           # Shared configuration files
└── docker-compose.yml # Local development setup
```

## 🏗 Development Setup

### Prerequisites

- Node.js 18+
- Python 3.11+
- Docker & Docker Compose
- Git

### Quick Start

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd ally-platform
   ```

2. **Setup environment variables**
   ```bash
   cp .env.example .env
   # Edit .env with your configuration
   ```

3. **Start development environment**
   ```bash
   docker-compose up -d
   ```

4. **Install dependencies**
   ```bash
   # Frontend
   cd frontend && npm install
   
   # Backend
   cd backend && pip install -r requirements.txt
   ```

5. **Run development servers**
   ```bash
   # Frontend (http://localhost:3000)
   cd frontend && npm run dev
   
   # Backend (http://localhost:8000)
   cd backend && uvicorn main:app --reload
   ```

## 🔧 Configuration

All configuration values are easily changeable through environment variables. See `.env.example` for required settings.

## 📖 Documentation

- [API Documentation](./docs/api.md)
- [Frontend Guide](./docs/frontend.md)
- [Backend Guide](./docs/backend.md)
- [Deployment Guide](./docs/deployment.md)

## 🧪 Testing

```bash
# Run all tests
npm run test

# Backend tests
cd backend && pytest

# Frontend tests
cd frontend && npm test
```

## 🚀 Deployment

```bash
# Production build
docker-compose -f docker-compose.prod.yml up -d
```

## 📄 License

MIT License - see [LICENSE](LICENSE) file for details.

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## 📞 Support

For support and questions, please contact [support@ally-platform.com](mailto:support@ally-platform.com)

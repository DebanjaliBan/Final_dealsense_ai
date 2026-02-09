# Docker Setup Guide

## Prerequisites

1. **Install Docker Desktop**: [Download](https://www.docker.com/products/docker-desktop)
   - Windows: Docker Desktop for Windows
   - Mac: Docker Desktop for Mac
   - Linux: Docker Engine

2. **Verify installation**:
   ```bash
   docker --version
   docker-compose --version
   ```

---

## Quick Start

### 1. Clone/Navigate to repository
```bash
cd Final_dealsense_ai
```

### 2. Build Docker images
```bash
docker-compose build
```

### 3. Start all services
```bash
docker-compose up
```

Services will start:
- **Backend API**: http://localhost:8000
- **Frontend UI**: http://localhost:3000
- **Redis**: localhost:6379 (internal only)

---

## Environment Configuration

### Add your environment variables

Create a `.env` file in the root directory:

```env
# Backend Environment Variables
PYTHONUNBUFFERED=1
PORT=8000

# Azure/OpenAI (if using)
AZURE_SEARCH_SERVICE=your-service-name
AZURE_SEARCH_KEY=your-key
OPENAI_API_KEY=your-key
AZURE_OPENAI_KEY=your-key

# Frontend
VITE_API_URL=http://backend:8000

# Redis
REDIS_URL=redis://redis:6379
```

Then run:
```bash
docker-compose --env-file .env up
```

---

## Common Commands

### Start services in background
```bash
docker-compose up -d
```

### View logs
```bash
# All services
docker-compose logs -f

# Specific service
docker-compose logs -f backend
docker-compose logs -f frontend
```

### Stop services
```bash
docker-compose stop
```

### Stop and remove everything
```bash
docker-compose down
```

### Remove all data (including volumes)
```bash
docker-compose down -v
```

### Rebuild after code changes
```bash
docker-compose build --no-cache
docker-compose up
```

---

## Development Mode (Auto-reload)

Uncomment volumes in `docker-compose.yml`:

```yaml
backend:
  volumes:
    - ./backend:/app/backend  # Enable hot-reload
```

Then start:
```bash
docker-compose up
```

Code changes will auto-reload!

---

## Troubleshooting

### Port already in use
```bash
# Check what's using ports
netstat -ano | findstr :3000   # Windows
lsof -i :3000                  # Mac/Linux

# Change ports in docker-compose.yml:
# ports:
#   - "3001:3000"  # Use 3001 instead
```

### Container exits immediately
```bash
# Check logs
docker-compose logs backend
docker-compose logs frontend
```

### Need to access container shell
```bash
# Enter backend container
docker exec -it dealsense-backend bash

# Enter frontend container
docker exec -it dealsense-frontend sh

# Run Python commands
docker exec -it dealsense-backend python -c "import backend.api; print('OK')"
```

### Rebuild if dependencies change
```bash
docker-compose build --no-cache
```

---

## Sharing with Others

Users just need to:

1. Install Docker Desktop
2. Clone your repo
3. Run:
   ```bash
   docker-compose up
   ```

**That's it! No Python, Node.js, or dependency installations needed.**

---

## Production Deployment

### For AWS/GCP/Azure:

1. Build and push images:
```bash
docker build -f Dockerfile.backend -t your-registry/dealsense-backend:latest .
docker build -f Dockerfile.frontend -t your-registry/dealsense-frontend:latest .
docker push your-registry/dealsense-backend:latest
docker push your-registry/dealsense-frontend:latest
```

2. Use Kubernetes, Docker Swarm, or managed container services

### For simple cloud hosting:

- **Fly.io** (similar to Render)
- **DigitalOcean App Platform**
- **AWS ECS / Fargate**
- **Google Cloud Run**
- **Azure Container Instances**

---

## File Structure

```
.
├── Dockerfile.backend       # Backend Python container
├── Dockerfile.frontend      # Frontend Node.js container
├── docker-compose.yml       # Orchestration config
├── .dockerignore           # Files to exclude from images
├── requirements.txt        # Python dependencies
├── backend/                # Backend code
├── ui/seller_panel/        # Frontend code
└── .env                    # Environment variables (create this)
```

---

## Next Steps

1. ✅ Run `docker-compose up`
2. ✅ Test at http://localhost:3000
3. ✅ Share repo with others - they just run the same command!
4. ✅ (Optional) Push to cloud container registry for remote deployment

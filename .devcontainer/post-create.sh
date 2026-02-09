#!/bin/bash
set -e

echo "🚀 Setting up DealSense AI development environment..."

# Python setup
echo "📦 Installing Python dependencies..."
python -m pip install --upgrade pip
pip install -r requirements.txt

# Frontend setup
echo "📦 Installing Node.js dependencies..."
cd ui/seller_panel
npm install
npm run build
cd ../..

# Create .env template if it doesn't exist
if [ ! -f .env ]; then
  echo "📝 Creating .env template..."
  cat > .env << 'EOF'
# Backend Configuration
PYTHONUNBUFFERED=1
PORT=8000

# Azure/OpenAI Configuration (add your keys)
# AZURE_SEARCH_SERVICE=your-service-name
# AZURE_SEARCH_KEY=your-key
# OPENAI_API_KEY=your-key
# AZURE_OPENAI_KEY=your-key

# Frontend
VITE_API_URL=http://localhost:8000

# Redis
REDIS_URL=redis://localhost:6379
EOF
  echo "✅ .env created - add your API keys!"
fi

# Create startup script
cat > /tmp/startup.sh << 'EOF'
#!/bin/bash
echo ""
echo "╔════════════════════════════════════════════════════════════╗"
echo "║   🚀 DealSense AI - Development Environment Ready!        ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""
echo "📍 Quick Start:"
echo ""
echo "  Terminal 1 - Start Backend:"
echo "  $ python -m uvicorn backend.api:app --host 0.0.0.0 --port 8000 --reload"
echo ""
echo "  Terminal 2 - Start Frontend:"
echo "  $ cd ui/seller_panel && npm run dev"
echo ""
echo "  Or run both together:"
echo "  $ npm run dev:all  (if available)"
echo ""
echo "🌐 Access:"
echo "  Frontend: http://localhost:3000"
echo "  Backend:  http://localhost:8000"
echo "  API Docs: http://localhost:8000/docs"
echo ""
echo "📝 Edit .env file to add your API keys"
echo ""
EOF

chmod +x /tmp/startup.sh

echo ""
echo "✅ Setup complete!"
echo ""
bash /tmp/startup.sh

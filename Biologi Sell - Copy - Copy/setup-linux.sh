#!/bin/bash
# Setup script untuk macOS dan Linux
# Automatic setup untuk development environment

echo ""
echo "╔═══════════════════════════════════════════════════════╗"
echo "║   Biology Learning Platform - Linux/Mac Setup Script  ║"
echo "║   CellXplore - Platform Pembelajaran Biologi          ║"
echo "╚═══════════════════════════════════════════════════════╝"
echo ""

# Check jika Python installed
if ! command -v python3 &> /dev/null; then
    echo "❌ ERROR: Python3 tidak ditemukan!"
    echo ""
    echo "Silakan install Python dari https://www.python.org/downloads/"
    echo ""
    echo "Atau gunakan package manager:"
    echo "  Ubuntu/Debian: sudo apt-get install python3 python3-pip python3-venv"
    echo "  macOS: brew install python3"
    exit 1
fi

echo "✅ Python3 ditemukan"

# Create virtual environment
echo ""
echo "📦 Membuat virtual environment..."
python3 -m venv venv
if [ $? -ne 0 ]; then
    echo "❌ ERROR: Gagal membuat virtual environment"
    exit 1
fi

echo "✅ Virtual environment created"

# Activate virtual environment
echo ""
echo "🚀 Mengaktifkan virtual environment..."
source venv/bin/activate

echo "✅ Virtual environment activated"

# Install requirements
echo ""
echo "📚 Installing dependencies dari requirements.txt..."
pip install -r requirements.txt
if [ $? -ne 0 ]; then
    echo "❌ ERROR: Gagal install dependencies"
    exit 1
fi

echo "✅ Dependencies installed"

# Create .env from template
if [ ! -f .env ]; then
    echo ""
    echo "⚙️  Creating .env file dari .env.example..."
    cp .env.example .env
    echo "✅ .env file created"
    echo "⚠️  IMPORTANT: Edit .env dan ubah SECRET_KEY untuk production"
else
    echo "ℹ️  .env file sudah ada, skipping..."
fi

# Create data folder
if [ ! -d data ]; then
    echo ""
    echo "📁 Creating data folder..."
    mkdir -p data
    echo "✅ Data folder created"
fi

# Make scripts executable
chmod +x setup-windows.bat 2>/dev/null || true
chmod +x setup-linux.sh 2>/dev/null || true

echo ""
echo ""
echo "╔═══════════════════════════════════════════════════════╗"
echo "║             ✅ SETUP SELESAI!                         ║"
echo "╚═══════════════════════════════════════════════════════╝"
echo ""
echo "🎯 NEXT STEPS:"
echo ""
echo "1. Edit .env file (optional untuk development):"
echo "   FLASK_DEBUG=True"
echo ""
echo "2. Jalankan server:"
echo "   python app.py"
echo ""
echo "3. Buka browser:"
echo "   http://localhost:5000"
echo ""
echo "4. Baca dokumentasi:"
echo "   - README.md (Setup & Features)"
echo "   - README-DEPLOYMENT.md (Deployment Guide)"
echo "   - FIXES-SUMMARY.md (Perbaikan yang dilakukan)"
echo ""
echo "📞 Tips:"
echo "- Virtual environment akan auto-deactivate saat close terminal"
echo "- Untuk run lagi: source venv/bin/activate"
echo ""

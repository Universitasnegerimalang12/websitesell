@echo off
REM Setup script untuk Windows
REM Automatic setup untuk development environment

echo.
echo ╔═══════════════════════════════════════════════════════╗
echo ║   Biology Learning Platform - Windows Setup Script    ║
echo ║   CellXplore - Platform Pembelajaran Biologi          ║
echo ╚═══════════════════════════════════════════════════════╝
echo.

REM Check jika Python installed
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ ERROR: Python tidak ditemukan!
    echo.
    echo Silakan install Python dari https://www.python.org/downloads/
    echo Pastikan centang "Add Python to PATH" saat install
    pause
    exit /b 1
)

echo ✅ Python ditemukan

REM Create virtual environment
echo.
echo 📦 Membuat virtual environment...
python -m venv venv
if %errorlevel% neq 0 (
    echo ❌ ERROR: Gagal membuat virtual environment
    pause
    exit /b 1
)

echo ✅ Virtual environment created

REM Activate virtual environment
echo.
echo 🚀 Mengaktifkan virtual environment...
call venv\Scripts\activate.bat

echo ✅ Virtual environment activated

REM Install requirements
echo.
echo 📚 Installing dependencies from requirements.txt...
pip install -r requirements.txt
if %errorlevel% neq 0 (
    echo ❌ ERROR: Gagal install dependencies
    pause
    exit /b 1
)

echo ✅ Dependencies installed

REM Create .env from template
if not exist .env (
    echo.
    echo ⚙️  Creating .env file dari .env.example...
    copy .env.example .env
    echo ✅ .env file created
    echo ⚠️  IMPORTANT: Edit .env dan ubah SECRET_KEY untuk production
) else (
    echo ℹ️  .env file sudah ada, skipping...
)

REM Create data folder
if not exist data (
    echo.
    echo 📁 Creating data folder...
    mkdir data
    echo ✅ Data folder created
)

echo.
echo.
echo ╔═══════════════════════════════════════════════════════╗
echo ║             ✅ SETUP SELESAI!                         ║
echo ╚═══════════════════════════════════════════════════════╝
echo.
echo 🎯 NEXT STEPS:
echo.
echo 1. Edit .env file (optional untuk development):
echo    set FLASK_DEBUG=True
echo.
echo 2. Jalankan server:
echo    python app.py
echo.
echo 3. Buka browser:
echo    http://localhost:5000
echo.
echo 4. Baca dokumentasi:
echo    - README.md (Setup & Features)
echo    - README-DEPLOYMENT.md (Deployment Guide)
echo    - FIXES-SUMMARY.md (Perbaikan yang dilakukan)
echo.
echo 📞 Tips:
echo - Virtual environment akan auto-deactivate saat close terminal
echo - Untuk run lagi, ketik: venv\Scripts\activate.bat
echo.
pause

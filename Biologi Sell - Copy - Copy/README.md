# Website Pembelajaran Biologi - CellXplore

# Panduan lengkap untuk setup, development, dan deployment

## 📋 Daftar Isi

1. [Setup Lokal](#setup-lokal)
2. [Menjalankan Development Server](#menjalankan-development-server)
3. [Struktur Project](#struktur-project)
4. [Fitur](#fitur)
5. [Deployment](#deployment)
6. [Troubleshooting](#troubleshooting)

---

## 🔧 Setup Lokal

### Requirements

- Python 3.8 atau lebih tinggi
- pip (Python package manager)
- Browser modern (Chrome, Firefox, Safari, Edge)

### Langkah Setup

1. **Clone atau download project**

   ```bash
   cd "Biologi Sell - Copy - Copy"
   ```

2. **Buat virtual environment**

   ```bash
   python -m venv venv
   ```

3. **Aktifkan virtual environment**
   - **Windows:**
     ```bash
     venv\Scripts\activate
     ```
   - **Mac/Linux:**
     ```bash
     source venv/bin/activate
     ```

4. **Install dependencies**

   ```bash
   pip install -r requirements.txt
   ```

5. **Setup environment variables**
   ```bash
   cp .env.example .env
   # Edit .env jika perlu
   ```

---

## 🚀 Menjalankan Development Server

### Start Backend (Flask)

```bash
python app.py
```

Server akan berjalan di `http://localhost:5000`

### Open Frontend

Buka browser dan kunjungi `http://localhost:5000`

### Debug Mode

Untuk development, gunakan:

```bash
export FLASK_DEBUG=True  # Linux/Mac
set FLASK_DEBUG=True     # Windows Command Prompt
```

---

## 📁 Struktur Project

```
Biologi Sell - Copy - Copy/
├── index.html              # HTML utama
├── script.js               # JavaScript utama
├── api-integration.js      # API client functions
├── styles.css              # CSS styling
├── app.py                  # Flask backend
├── config.json             # Konfigurasi aplikasi
├── requirements.txt        # Python dependencies
├── .env.example            # Template environment variables
├── .gitignore              # Git ignore rules
├── Procfile                # Heroku deployment config
├── runtime.txt             # Python version for Heroku
├── README-DEPLOYMENT.md    # Panduan deployment lengkap
├── Image/                  # Folder gambar dan video
│   ├── Logo.png
│   ├── VideoSel.mp4
│   └── ... (gambar/video lainnya)
├── Mind Mapp/              # Folder mind map resources
└── data/                   # Folder untuk JSON data files
    ├── users.json
    ├── reflections.json
    ├── lkpd.json
    └── scores.json
```

---

## ✨ Fitur

### Untuk Siswa

- ✅ Pembelajaran interaktif dengan video dan gambar
- ✅ Refleksi diri (self-reflection)
- ✅ LKPD (Lembar Kerja Peserta Didik) submission
- ✅ Quiz dan evaluasi dengan scoring
- ✅ Tracking progress pembelajaran
- ✅ Glossary (daftar istilah)

### Untuk Developer

- ✅ REST API untuk data management
- ✅ CORS enabled untuk cross-origin requests
- ✅ Error handling yang robust
- ✅ Environment-based configuration
- ✅ Production-ready setup

---

## 🌐 API Endpoints

### User Management

- `POST /api/users` - Create new user
- `GET /api/users/<user_id>` - Get user profile
- `GET /api/users/<user_id>/profile` - Get user stats

### Reflections

- `POST /api/reflections` - Save reflection
- `GET /api/reflections/<user_id>` - Get user reflections

### LKPD Submission

- `POST /api/lkpd` - Submit LKPD
- `GET /api/lkpd/<user_id>` - Get user LKPD submissions

### Scores

- `POST /api/scores` - Save score
- `GET /api/scores/<user_id>` - Get user scores

### Health Check

- `GET /api/health` - Server health check

---

## 🚀 Deployment

**Lihat [README-DEPLOYMENT.md](README-DEPLOYMENT.md) untuk panduan lengkap deployment.**

### Quick Deploy to Heroku

```bash
heroku create your-app-name
git push heroku main
heroku open
```

---

## 🐛 Troubleshooting

### Problem: API Not Responding

**Solution:**

1. Pastikan backend sudah running (`python app.py`)
2. Check browser console untuk error messages
3. Verify API URL di `api-integration.js`

### Problem: Static Files (Images/Video) Not Loading

**Solution:**

1. Pastikan folder `Image/` sudah ada di project root
2. Verify file paths di HTML adalah relative paths
3. Check file permissions

### Problem: CORS Errors

**Solution:**
Flask sudah dikonfigurasi dengan CORS. Jika masih error:

1. Check `app.py` CORS settings
2. Verify `Access-Control-Allow-Origin` header

### Problem: Data Not Saving

**Solution:**

1. Pastikan folder `data/` sudah ada (akan auto-create)
2. Check file permissions di `data/` folder
3. Verify JSON file format

---

## 📞 Support & Dokumentasi

- **Developer**: Dewi Aisyah Widiawati
- **Tahun**: 2026
- **Materi**: Biologi Sel (Struktur dan Fungsi Sel)

---

## 📝 License

Untuk tujuan pendidikan. Silakan hubungi developer untuk keperluan komersial.

---

**Happy Learning! 🎓**

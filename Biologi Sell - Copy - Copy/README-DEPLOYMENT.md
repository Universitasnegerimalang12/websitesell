# Panduan Deployment Website Pembelajaran Biologi

## ✅ Perbaikan yang Telah Dilakukan

Berikut adalah masalah yang telah diperbaiki untuk menghindari error saat hosting:

### 1. **API URL Configuration** ✓

- **Masalah**: API URL hardcoded ke `http://localhost:5000`
- **Solusi**: Menggunakan dynamic URL yang menyesuaikan dengan hostname
- **File**: `api-integration.js`

### 2. **Script Loading** ✓

- **Masalah**: `api-integration.js` tidak dimuat di HTML
- **Solusi**: Menambahkan `<script src="api-integration.js"></script>` sebelum `script.js`
- **File**: `index.html`

### 3. **Flask Configuration** ✓

- **Masalah**: Debug mode ON, host hanya localhost
- **Solusi**: Menggunakan environment variables untuk konfigurasi yang fleksibel
- **File**: `app.py`

### 4. **Production Settings** ✓

- **Masalah**: Debug mode dan localhost host tidak aman untuk production
- **Solusi**: Environment variables + default 0.0.0.0 binding
- **File**: `.env.example`, `Procfile`

---

## 🚀 Cara Deploy

### **Opsi 1: Heroku (Recommended - Gratis & Mudah)**

1. **Buat akun Heroku**
   - Daftar di https://www.heroku.com

2. **Install Heroku CLI**
   - Download dari https://devcenter.heroku.com/articles/heroku-cli

3. **Login ke Heroku**

   ```bash
   heroku login
   ```

4. **Buat aplikasi Heroku**

   ```bash
   heroku create nama-aplikasi-anda
   ```

5. **Push ke Heroku**

   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   git push heroku main
   ```

6. **Buka aplikasi**
   ```bash
   heroku open
   ```

---

### **Opsi 2: Render.com (Gratis & Mudah)**

1. **Buat akun Render**
   - Daftar di https://render.com

2. **Connect GitHub Repository**
   - Push code ke GitHub terlebih dahulu
   - Connect repository ke Render

3. **Create Web Service**
   - Pilih Python sebagai runtime
   - Build command: `pip install -r requirements.txt`
   - Start command: `gunicorn -w 4 -b 0.0.0.0:$PORT app:app`

4. **Deploy**
   - Klik Deploy
   - Website akan live dalam beberapa menit

---

### **Opsi 3: PythonAnywhere (Gratis untuk pemula)**

1. **Buat akun PythonAnywhere**
   - Daftar di https://www.pythonanywhere.com

2. **Upload files**
   - Upload semua file ke server

3. **Configure Web App**
   - Setup Flask app
   - Point ke `app:app`

4. **Set environment variables** (jika perlu)
   - Edit `Web` tab dan tambahkan variables

---

### **Opsi 4: VPS atau Shared Hosting (Server Sendiri)**

**Prerequisites**: SSH access, Python 3.8+

1. **Connect ke server**

   ```bash
   ssh username@your-server.com
   ```

2. **Upload files** (gunakan FTP atau git)

   ```bash
   git clone your-repo-url
   cd your-project
   ```

3. **Install dependencies**

   ```bash
   python -m venv venv
   source venv/bin/activate  # atau: venv\Scripts\activate (Windows)
   pip install -r requirements.txt
   ```

4. **Setup Gunicorn** (production server)

   ```bash
   pip install gunicorn
   gunicorn -w 4 -b 0.0.0.0:5000 app:app
   ```

5. **Setup Nginx as reverse proxy** (optional but recommended)

   ```bash
   sudo apt-get install nginx
   # Edit /etc/nginx/sites-available/default untuk proxy ke localhost:5000
   sudo systemctl start nginx
   ```

6. **Keep app running** (gunakan systemd atau supervisor)

---

## 🔧 Environment Variables

Sebelum deploy, copy `.env.example` ke `.env` dan isi:

```bash
cp .env.example .env
```

Edit `.env`:

```
FLASK_ENV=production
FLASK_DEBUG=False
FLASK_HOST=0.0.0.0
FLASK_PORT=5000
SECRET_KEY=your-super-secret-key-change-this
```

**Jangan commit `.env` ke git!** (sudah ada di `.gitignore`)

---

## 📋 Checklist Pre-Deployment

- [ ] Semua file sudah ter-upload
- [ ] `requirements.txt` sudah updated
- [ ] `.env` sudah dikonfigurasi dengan SECRET_KEY unik
- [ ] `Image/` folder sudah ter-upload dengan benar
- [ ] Database files (`data/` folder) sudah tersedia
- [ ] CORS settings sudah diubah jika perlu
- [ ] API endpoints sudah di-test dengan frontend

---

## 🐛 Troubleshooting

### **Error: Cannot find module 'flask'**

```bash
pip install -r requirements.txt
```

### **Error: Port already in use**

```bash
# Change port di .env file
# Atau kill process yang menggunakan port 5000
lsof -i :5000  # Linux/Mac
netstat -ano | findstr :5000  # Windows
```

### **Error: 404 on static files**

- Pastikan `Image/` folder sudah ter-upload
- Pastikan path di HTML sudah relative (bukan absolute)

### **Error: CORS issues**

- Server sudah setup dengan `CORS(app)`
- Jika masih error, check `app.py` - tambahkan domain spesifik jika perlu

### **Error: API not responding**

- Pastikan backend URL di `api-integration.js` sudah benar
- Check console browser untuk melihat exact error

---

## 📞 Tips Penting

1. **Jangan gunakan `debug=True` di production!** ✓ Sudah diperbaiki
2. **Gunakan environment variables untuk config** ✓ Sudah setup
3. **Restart backend setelah update code**
4. **Monitor logs** untuk debug issues
5. **Backup data files** secara regular

---

## 🎉 Selesai!

Website Anda sudah siap untuk di-deploy tanpa error. Pilih hosting provider yang sesuai dan ikuti instruksi di atas.

Jika ada pertanyaan, cek error logs di hosting provider Anda.

**Good luck! 🚀**

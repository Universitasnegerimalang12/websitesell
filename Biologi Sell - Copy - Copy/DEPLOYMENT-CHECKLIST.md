# ✅ PRE-DEPLOYMENT VERIFICATION CHECKLIST

Gunakan checklist ini untuk memastikan website siap di-deploy tanpa error.

## 📋 FILE VERIFICATION

### Core Files

- [ ] `index.html` - Exists dan contains api-integration.js script
- [ ] `script.js` - Updated dengan error handling
- [ ] `api-integration.js` - Dynamic API URL configured
- [ ] `app.py` - Using environment variables untuk host/port
- [ ] `config.json` - Debug mode OFF (debug: false)
- [ ] `styles.css` - All present

### Configuration Files

- [ ] `requirements.txt` - Created with all dependencies
- [ ] `Procfile` - Created dengan Gunicorn config
- [ ] `.env.example` - Created dengan template
- [ ] `runtime.txt` - Created dengan Python version
- [ ] `.gitignore` - Updated dengan .env file
- [ ] `README.md` - Created dengan setup guide
- [ ] `README-DEPLOYMENT.md` - Created dengan deployment guide
- [ ] `FIXES-SUMMARY.md` - Created dengan summary
- [ ] `setup-windows.bat` - Created untuk Windows setup
- [ ] `setup-linux.sh` - Created untuk Linux/Mac setup

### Asset Folders

- [ ] `Image/` folder exists
  - [ ] `Logo.png` present
  - [ ] `VideoSel.mp4` present
  - [ ] Semua image files present
- [ ] `Mind Mapp/` folder exists dengan content
- [ ] `data/` folder auto-created saat app.py run

---

## 🔧 CODE VERIFICATION

### JavaScript Fixes

```javascript
// ✅ api-integration.js harus punya dynamic URL
const API_BASE_URL = (() => {
  if (
    window.location.hostname === "localhost" ||
    window.location.hostname === "127.0.0.1"
  ) {
    return "http://localhost:5000/api";
  } else {
    return `${window.location.protocol}//${window.location.host}/api`;
  }
})();
```

### HTML Fixes

```html
<!-- ✅ api-integration.js HARUS di-load sebelum script.js -->
<script src="api-integration.js"></script>
<script src="script.js"></script>
```

### Python Fixes

```python
# ✅ app.py harus punya environment variable handling
import os
debug_mode = os.getenv('FLASK_DEBUG', 'False').lower() == 'true'
host = os.getenv('FLASK_HOST', '0.0.0.0')
port = int(os.getenv('FLASK_PORT', 5000))
app.run(debug=debug_mode, host=host, port=port, threaded=True)
```

---

## 🌐 LOCAL TESTING (Before Deploy)

### Setup

- [ ] Run `setup-windows.bat` (Windows) atau `setup-linux.sh` (Linux/Mac)
- [ ] Virtual environment activated
- [ ] Dependencies installed (`pip install -r requirements.txt`)
- [ ] `.env` file created dari `.env.example`

### Testing

- [ ] Start backend: `python app.py`
- [ ] Open http://localhost:5000 di browser
- [ ] Splash screen muncul dengan benar
- [ ] Click "Mulai Belajar" - navigate ke main content
- [ ] Test scroll dan navigation
- [ ] Test modal opening/closing
- [ ] Test game/quiz functionality
- [ ] Check browser console - tidak ada error messages
- [ ] Check Network tab di DevTools - API calls berhasil

### API Testing

- [ ] POST /api/users - membuat user baru
- [ ] GET /api/users/{id} - retrieve user data
- [ ] GET /api/health - server health check
- [ ] Semua API calls return 200/201 status

---

## 📦 DEPLOYMENT PREPARATION

### Environment Configuration

- [ ] `.env` file created (copy dari `.env.example`)
- [ ] `FLASK_ENV=production` di `.env`
- [ ] `FLASK_DEBUG=False` di `.env`
- [ ] `SECRET_KEY` diisi dengan random string unik di `.env`
- [ ] `FLASK_HOST=0.0.0.0` untuk production

### Git Repository (if using)

- [ ] `.gitignore` updated dengan `.env`
- [ ] `.env` file NOT committed (akan di-add ke `.gitignore`)
- [ ] `requirements.txt` committed
- [ ] Semua file committed dan ready to push

### Hosting Provider Setup

Pilih salah satu dan setup:

- [ ] **Heroku**: Account created, app name reserved
- [ ] **Render.com**: Repository connected, web service configured
- [ ] **PythonAnywhere**: Account created, web app setup
- [ ] **VPS/Server**: SSH access working, Python3 installed

---

## 🚀 DEPLOYMENT CHECKLIST

### Before Pushing

- [ ] All files locally tested dan working
- [ ] No console errors
- [ ] API endpoints responding correctly
- [ ] Static files (images/videos) loading

### Deployment (Choose ONE)

- [ ] **Heroku**: `git push heroku main`
- [ ] **Render**: GitHub connected dan auto-deployed
- [ ] **PythonAnywhere**: Files uploaded via FTP
- [ ] **VPS**: Git push atau manual upload

### Post-Deployment (IMPORTANT!)

- [ ] Open production URL di browser
- [ ] Test main functionality
  - [ ] Splash screen loading
  - [ ] Navigation working
  - [ ] All pages accessible
  - [ ] Videos/images loading
- [ ] Test API integration
  - [ ] Check browser console untuk errors
  - [ ] Check Network tab untuk API responses
  - [ ] Try submitting quiz/reflection
- [ ] Check server logs untuk any errors
- [ ] Monitor performance

---

## 🔒 SECURITY CHECKLIST

- [ ] `DEBUG=False` di production
- [ ] `SECRET_KEY` adalah random, unik, dan strong
- [ ] `.env` file NOT publicly accessible
- [ ] HTTPS enabled (if hosting provider supports)
- [ ] CORS configured dengan proper domains
- [ ] No sensitive info di code/comments
- [ ] File permissions set correctly (if VPS)

---

## 📊 MONITORING & MAINTENANCE

### First 24 Hours

- [ ] Monitor error logs
- [ ] Test all major features
- [ ] Check performance/response time
- [ ] Verify data persistence
- [ ] Test on multiple browsers/devices

### Ongoing

- [ ] Regular backups of data folder
- [ ] Monitor server health
- [ ] Keep dependencies updated
- [ ] Review error logs weekly
- [ ] Scale resources if needed

---

## 📞 COMMON ISSUES & FIXES

If any issue occurs, refer to:

1. `FIXES-SUMMARY.md` - Perbaikan yang dilakukan
2. `README-DEPLOYMENT.md` - Troubleshooting section
3. Browser console - untuk JavaScript errors
4. Server logs - untuk backend errors

---

## ✨ FINAL VERIFICATION

```
Website Status: ___________________________________________

Deployment Date: ________________  Deployed By: ________________

Production URL: _____________________________________________

Notes/Issues: _______________________________________________
________________________________________________________________

Sign-off: ✅ Ready for Production
         ⚠️ Issues to fix:
         ❌ NOT READY - Needs more testing
```

---

## 🎉 SUCCESS INDICATORS

✅ Website is live at production URL
✅ All pages load without errors
✅ API is responding from production domain
✅ Images and videos loading correctly
✅ Quiz/reflection submission working
✅ No console errors in browser DevTools
✅ Logs show normal operation
✅ Response time is acceptable

---

**Gunakan checklist ini sebelum setiap deployment untuk avoid common issues!**

**Status: 📋 USE THIS FOR EVERY DEPLOYMENT**

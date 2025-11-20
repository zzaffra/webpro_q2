# 🚀 DEPLOYMENT GUIDE - MelodySchedule

## Current Status: Java Not Installed

Java JDK is not currently installed or not in your system PATH. Here are your deployment options:

---

## 📦 Option 1: Quick Preview (View Design Only)

### Using Python (Recommended)

1. **Check if Python is installed:**
   ```powershell
   python --version
   ```

2. **If Python is installed, start server:**
   ```powershell
   cd "C:\Users\lenovo\OneDrive\Documents\WebPro\EF234301_WebPro_-Q2_5025231310_Nadya-Zafira"
   python -m http.server 8000
   ```

3. **Open browser:**
   - Visit: `http://localhost:8000/index.jsp`
   - You can view the beautiful design
   - Note: CRUD operations won't work without JSP server

### Using Node.js

1. **If you have Node.js:**
   ```powershell
   npx http-server -p 3000
   ```

2. **Open browser:**
   - Visit: `http://localhost:3000/index.jsp`

### Direct Browser Open

1. **Right-click on `index.jsp`**
2. **Open with → Your web browser**
3. View the static design (no dynamic features)

---

## ✅ Option 2: Full JSP Deployment (All Features Working)

This is the recommended approach for testing all CRUD operations.

### Step 1: Install Java JDK

1. **Download Java JDK:**
   - Visit: https://www.oracle.com/java/technologies/downloads/
   - Download JDK 8, 11, or 17 (any LTS version)
   - Choose Windows x64 Installer

2. **Install Java:**
   - Run the installer
   - **IMPORTANT**: Note the installation path (e.g., `C:\Program Files\Java\jdk-17`)

3. **Add Java to PATH:**
   
   **Method A - Automatic (During Install):**
   - Check "Add to PATH" during installation (if available)
   
   **Method B - Manual:**
   - Press `Win + R`, type `sysdm.cpl`, press Enter
   - Go to "Advanced" tab → "Environment Variables"
   - Under "System variables", find "Path" → Click "Edit"
   - Click "New" → Add: `C:\Program Files\Java\jdk-XX\bin` (replace XX with your version)
   - Click OK on all dialogs

4. **Verify Installation:**
   ```powershell
   # Close and reopen PowerShell, then run:
   java -version
   javac -version
   ```

### Step 2: Download Apache Tomcat

1. **Download Tomcat:**
   - Visit: https://tomcat.apache.org/download-90.cgi
   - Download "64-bit Windows zip" under Core
   - File: `apache-tomcat-9.0.XX-windows-x64.zip`

2. **Extract Tomcat:**
   - Extract to: `C:\apache-tomcat-9.0.XX`
   - Remember this path!

### Step 3: Compile Java Classes

1. **Open PowerShell as Administrator:**
   ```powershell
   cd "C:\Users\lenovo\OneDrive\Documents\WebPro\EF234301_WebPro_-Q2_5025231310_Nadya-Zafira\WEB-INF\classes"
   javac -encoding UTF-8 *.java
   ```

2. **Verify Compilation:**
   ```powershell
   dir *.class
   ```
   You should see 5 .class files:
   - `DatabaseHelper.class`
   - `User.class`
   - `Playlist.class`
   - `Song.class`
   - `Schedule.class`

### Step 4: Deploy to Tomcat

**Method A - Copy Entire Folder:**
```powershell
# Create deployment folder
New-Item -ItemType Directory -Path "C:\apache-tomcat-9.0.XX\webapps\melodyscheduler" -Force

# Copy all files
xcopy /E /I /Y "C:\Users\lenovo\OneDrive\Documents\WebPro\EF234301_WebPro_-Q2_5025231310_Nadya-Zafira\*" "C:\apache-tomcat-9.0.XX\webapps\melodyscheduler\"
```

**Method B - Create WAR File:**
```powershell
cd "C:\Users\lenovo\OneDrive\Documents\WebPro\EF234301_WebPro_-Q2_5025231310_Nadya-Zafira"
jar -cvf melodyscheduler.war *
move melodyscheduler.war C:\apache-tomcat-9.0.XX\webapps\
```

### Step 5: Start Tomcat

1. **Start Tomcat Server:**
   ```powershell
   cd C:\apache-tomcat-9.0.XX\bin
   .\startup.bat
   ```

2. **Wait for startup message:**
   - Look for: "Server startup in [X] milliseconds"
   - Check the console for any errors

3. **Verify Tomcat is running:**
   - Open browser: `http://localhost:8080`
   - You should see Tomcat welcome page

### Step 6: Access Your Application

1. **Open your browser**

2. **Visit:**
   ```
   http://localhost:8080/melodyscheduler/
   ```

3. **Login with demo account:**
   - Email: `demo@melody.com`
   - Password: `demo123`

4. **Test all features:**
   - Create playlists
   - Add songs
   - Create schedules
   - Edit profile
   - View dashboard

---

## 🔧 Option 3: Use VS Code with Tomcat Extension

If you prefer using VS Code:

1. **Install Extensions:**
   - "Tomcat for Java" by Wei Shen
   - "Java Extension Pack" by Microsoft

2. **Configure Tomcat in VS Code:**
   - Add Tomcat server in the extension
   - Right-click project → Run on Tomcat Server

---

## 🐛 Troubleshooting

### Problem: "javac not recognized"
**Solution:** Java is not installed or not in PATH. Follow Step 1 above.

### Problem: Port 8080 already in use
**Solution:** 
```powershell
# Find what's using port 8080
netstat -ano | findstr :8080

# Kill the process (replace XXXX with PID)
taskkill /PID XXXX /F

# Or change Tomcat port in conf/server.xml
```

### Problem: 404 Not Found on Tomcat
**Solution:**
- Verify files are in `webapps/melodyscheduler/`
- Check Tomcat logs: `logs/catalina.out`
- Ensure Java classes are compiled

### Problem: 500 Internal Server Error
**Solution:**
- Check if all .class files exist in `WEB-INF/classes/`
- View Tomcat logs for specific error
- Verify web.xml is properly configured

### Problem: Blank page or no styles
**Solution:**
- Check browser console for errors
- Verify CSS file path: `css/style.css`
- Clear browser cache

---

## 📊 Quick Deployment Checklist

- [ ] Java JDK installed and in PATH
- [ ] Apache Tomcat downloaded and extracted
- [ ] Java classes compiled (5 .class files)
- [ ] Project deployed to Tomcat webapps
- [ ] Tomcat server started
- [ ] Application accessible at localhost:8080
- [ ] Can login with demo account
- [ ] All CRUD operations working

---

## 🎯 Testing After Deployment

### 1. Test User Management
- [ ] Register new account
- [ ] Login with account
- [ ] View profile
- [ ] Edit profile
- [ ] Logout

### 2. Test Playlist Management
- [ ] Create playlist
- [ ] View playlist list
- [ ] Edit playlist
- [ ] Delete playlist

### 3. Test Song Management
- [ ] Add song to playlist
- [ ] View songs
- [ ] Play song with Spotify
- [ ] Edit song
- [ ] Delete song

### 4. Test Schedule Management
- [ ] Create schedule
- [ ] View today's schedules
- [ ] View upcoming schedules
- [ ] Edit schedule
- [ ] Delete schedule

### 5. Test Dashboard
- [ ] View statistics
- [ ] See playlists section
- [ ] See schedules section
- [ ] Featured Spotify player works

---

## 💡 Alternative: Use XAMPP (If you prefer)

XAMPP includes Tomcat, but you'll still need Java JDK installed:

1. Download XAMPP: https://www.apachefriends.org/
2. Install with Tomcat option
3. Follow compilation and deployment steps above

---

## 🆘 Need Help?

If you encounter issues:

1. **Check Tomcat Logs:**
   ```powershell
   type C:\apache-tomcat-9.0.XX\logs\catalina.out
   ```

2. **Verify Java Installation:**
   ```powershell
   java -version
   javac -version
   echo %JAVA_HOME%
   ```

3. **Check Project Structure:**
   ```powershell
   tree /F webapps\melodyscheduler
   ```

---

## ✨ Once Deployed Successfully

You'll have a fully functional web application with:
- ✅ Beautiful modern design
- ✅ 16 CRUD operations
- ✅ Spotify music integration
- ✅ Schedule management
- ✅ Responsive design
- ✅ User authentication

**Enjoy MelodySchedule! 🎵📅**

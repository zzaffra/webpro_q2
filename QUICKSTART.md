# 🚀 QUICK START GUIDE

## Option 1: Quick Test (No Compilation Required)

If you don't have Java installed or want to see the design first:

1. Open `index.jsp` directly in your browser
2. Navigate through the pages to see the beautiful design
3. Note: Dynamic features (login, CRUD) require a JSP server

## Option 2: Full Setup with Apache Tomcat

### Step 1: Install Java JDK

1. Download Java JDK 8+ from: https://www.oracle.com/java/technologies/downloads/
2. Install and add to PATH:
   - Search "Environment Variables" in Windows
   - Edit System Variables → PATH
   - Add: `C:\Program Files\Java\jdk-XX\bin`

### Step 2: Download Apache Tomcat

1. Go to: https://tomcat.apache.org/download-90.cgi
2. Download the ZIP file (e.g., `apache-tomcat-9.0.XX.zip`)
3. Extract to: `C:\apache-tomcat-9.0.XX`

### Step 3: Compile Java Classes

Run the setup script:
```powershell
cd "C:\Users\lenovo\OneDrive\Documents\WebPro\EF234301_WebPro_-Q2_5025231310_Nadya-Zafira"
.\setup.bat
```

Or manually:
```powershell
cd WEB-INF\classes
javac -encoding UTF-8 *.java
```

### Step 4: Deploy to Tomcat

**Method A: Copy Files**
```powershell
# Copy entire project folder
xcopy /E /I "C:\Users\lenovo\OneDrive\Documents\WebPro\EF234301_WebPro_-Q2_5025231310_Nadya-Zafira" "C:\apache-tomcat-9.0.XX\webapps\melodyscheduler"
```

**Method B: Create WAR File**
```powershell
cd "C:\Users\lenovo\OneDrive\Documents\WebPro\EF234301_WebPro_-Q2_5025231310_Nadya-Zafira"
jar -cvf melodyscheduler.war *
move melodyscheduler.war C:\apache-tomcat-9.0.XX\webapps\
```

### Step 5: Start Tomcat

```powershell
cd C:\apache-tomcat-9.0.XX\bin
.\startup.bat
```

Wait for message: "Server startup in [X] milliseconds"

### Step 6: Access the Application

Open your browser and visit:
```
http://localhost:8080/melodyscheduler/
```

## 🔐 Demo Login Credentials

```
Email: demo@melody.com
Password: demo123
```

## 📋 Feature Checklist

Try these features after login:

### User Management
- [ ] Register new account
- [ ] Login with credentials
- [ ] View profile
- [ ] Update profile (name, email, bio)
- [ ] Logout

### Playlist Management
- [ ] Create new playlist
- [ ] View all playlists
- [ ] Edit playlist details
- [ ] Delete playlist

### Song Management
- [ ] Add songs to playlist
- [ ] View songs in playlist
- [ ] Play song with Spotify embed
- [ ] Edit song information
- [ ] Delete song

### Schedule Management
- [ ] Create daily schedule
- [ ] View today's schedules
- [ ] View upcoming schedules
- [ ] Edit schedule
- [ ] Delete schedule
- [ ] Use different categories and colors

### Dashboard
- [ ] View statistics
- [ ] Quick access to playlists
- [ ] Quick access to schedules
- [ ] Listen to featured Spotify playlist

## 🎵 Getting Spotify URIs

1. Open Spotify (web or desktop)
2. Find a song you like
3. Right-click → Share → Copy Song Link
4. The URI format should be: `spotify:track:XXXXXXXXXX`
5. Or use track ID from URL: `https://open.spotify.com/track/XXXXXXXXXX`

Example songs to try:
- Blinding Lights: `spotify:track:0VjIjW4GlUZAMYd2vXMi3b`
- Levitating: `spotify:track:463CkQjx2Zk1yXoBuierM9`
- Shape of You: `spotify:track:7qiZfU4dY1lWllzX7mPBI0`

## 🐛 Common Issues

### Issue: "javac not recognized"
**Solution**: Install Java JDK and add to PATH (see Step 1)

### Issue: "Port 8080 already in use"
**Solution**: 
- Stop other applications using port 8080
- Or change Tomcat port in `conf/server.xml`

### Issue: "404 Not Found"
**Solution**: 
- Ensure project is in `webapps` folder
- Check folder name matches URL
- Verify Tomcat is running

### Issue: "500 Internal Server Error"
**Solution**: 
- Check if Java classes are compiled (`.class` files exist)
- View Tomcat logs: `logs/catalina.out`
- Ensure all JSP files are present

### Issue: Spotify player not loading
**Solution**: 
- Check internet connection
- Verify Spotify URI format
- Some songs may be region-restricted

## 📊 Testing CRUD Operations

### Test User CRUD
1. Register → Login → View Profile → Edit Profile → Logout ✅

### Test Playlist CRUD
1. Create "Workout Mix" playlist ✅
2. View playlist list ✅
3. Edit playlist name to "Gym Workout" ✅
4. Delete playlist ✅

### Test Song CRUD
1. Create playlist
2. Add 3 songs with Spotify URIs ✅
3. View songs ✅
4. Edit a song's details ✅
5. Delete a song ✅

### Test Schedule CRUD
1. Create schedule for today ✅
2. Create schedule for tomorrow ✅
3. View schedules on dashboard ✅
4. Edit a schedule ✅
5. Delete a schedule ✅

## 🎨 Browser Compatibility

Tested and works on:
- ✅ Google Chrome (Recommended)
- ✅ Microsoft Edge
- ✅ Mozilla Firefox
- ✅ Safari
- ✅ Opera

## 📱 Mobile Testing

The website is fully responsive! Test on:
- Smartphones (portrait and landscape)
- Tablets
- Different screen sizes

## 🔧 Development Tips

### Modify Colors
Edit `css/style.css` - CSS variables at the top

### Add New Feature
1. Create model class in `WEB-INF/classes/`
2. Add methods in `DatabaseHelper.java`
3. Create JSP page
4. Add to navigation menu

### Debug Mode
Check Tomcat logs for errors:
```powershell
type C:\apache-tomcat-9.0.XX\logs\catalina.out
```

## 📚 Project Structure

```
melodyscheduler/
├── WEB-INF/          # Configuration & Java classes
├── css/              # Stylesheets
├── js/               # JavaScript files
├── *.jsp             # JSP pages
└── README.md         # Documentation
```

## ✨ Key Features

- 🎯 **16 CRUD Operations** (4 entities × 4 operations)
- 🎨 **Beautiful Modern UI** with gradients and animations
- 📱 **Fully Responsive** design
- 🎵 **Spotify Integration** for music playback
- 📅 **Visual Calendar** with color coding
- 🔐 **Session Management** for security

## 🎉 Enjoy MelodySchedule!

Visit: http://localhost:8080/melodyscheduler/

Happy coding and organizing! 🎵📅

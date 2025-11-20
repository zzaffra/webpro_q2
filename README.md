# 🎵 MelodySchedule - Music & Schedule Management System

A beautiful, modern web application built with JSP (Java Server Pages) that combines music playlist management with daily schedule planning. Listen to your favorite Spotify tracks while organizing your day!

## ✨ Features

This application includes **8+ Complete CRUD Operations**:

### 1. User Management (CRUD)
- ✅ **Create**: User registration with email, password, name, and bio
- ✅ **Read**: View user profile information
- ✅ **Update**: Edit profile (name, email, bio)
- ✅ **Delete**: Account management (logout)

### 2. Playlist Management (CRUD)
- ✅ **Create**: Add new music playlists with name and description
- ✅ **Read**: View all playlists with song counts
- ✅ **Update**: Edit playlist details
- ✅ **Delete**: Remove playlists and associated songs

### 3. Song Management (CRUD)
- ✅ **Create**: Add songs to playlists with Spotify integration
- ✅ **Read**: View songs in each playlist
- ✅ **Update**: Edit song information (title, artist, duration, Spotify URI)
- ✅ **Delete**: Remove songs from playlists

### 4. Schedule Management (CRUD)
- ✅ **Create**: Add daily schedules with time, category, and color coding
- ✅ **Read**: View schedules by date (today, upcoming)
- ✅ **Update**: Edit schedule details
- ✅ **Delete**: Remove completed or cancelled schedules

### Additional Features
- 🎧 **Spotify Integration**: Embedded Spotify player for listening to tracks
- 📅 **Calendar View**: Visual schedule management with color categories
- 🎨 **Beautiful UI**: Modern gradient design with smooth animations
- 📱 **Responsive Design**: Works perfectly on desktop, tablet, and mobile
- 🔐 **Session Management**: Secure login/logout functionality
- ⚡ **Real-time Updates**: Dynamic content without page refresh

## 🏗️ Project Structure

```
EF234301_WebPro_-Q2_5025231310_Nadya-Zafira/
├── WEB-INF/
│   ├── web.xml                 # Web application configuration
│   └── classes/
│       ├── DatabaseHelper.java # Database operations & in-memory storage
│       ├── User.java          # User model
│       ├── Playlist.java      # Playlist model
│       ├── Song.java          # Song model
│       └── Schedule.java      # Schedule model
├── css/
│   └── style.css             # Beautiful modern styling with animations
├── js/
│   └── script.js             # Interactive JavaScript features
├── index.jsp                 # Landing page
├── login.jsp                 # User login (READ user, authentication)
├── register.jsp              # User registration (CREATE user)
├── profile.jsp               # View & edit profile (READ & UPDATE user)
├── logout.jsp                # Logout functionality (DELETE session)
├── dashboard.jsp             # Main dashboard (combined view)
├── playlists.jsp             # Playlist CRUD operations
├── songs.jsp                 # Song CRUD operations
├── schedules.jsp             # Schedule CRUD operations
├── error.jsp                 # Error handling page
└── README.md                 # This file
```

## 🚀 Getting Started

### Prerequisites

1. **Java Development Kit (JDK)** 8 or higher
2. **Apache Tomcat** 9.0 or higher
3. **Web Browser** (Chrome, Firefox, Edge, Safari)

### Installation Steps

#### Option 1: Using Apache Tomcat

1. **Download and Install Apache Tomcat**
   - Download from: https://tomcat.apache.org/download-90.cgi
   - Extract to a directory (e.g., `C:\apache-tomcat-9.0.XX`)

2. **Compile Java Classes**
   ```powershell
   cd "C:\Users\lenovo\OneDrive\Documents\WebPro\EF234301_WebPro_-Q2_5025231310_Nadya-Zafira\WEB-INF\classes"
   javac -cp . *.java
   ```

3. **Deploy the Application**
   - Copy the entire project folder to Tomcat's `webapps` directory
   - Rename it to `melodyscheduler` (or your preferred name)
   
   Or create a WAR file:
   ```powershell
   cd "C:\Users\lenovo\OneDrive\Documents\WebPro\EF234301_WebPro_-Q2_5025231310_Nadya-Zafira"
   jar -cvf melodyscheduler.war *
   # Copy melodyscheduler.war to Tomcat's webapps directory
   ```

4. **Start Tomcat**
   ```powershell
   # Windows
   cd C:\apache-tomcat-9.0.XX\bin
   .\startup.bat
   
   # Linux/Mac
   cd /path/to/tomcat/bin
   ./startup.sh
   ```

5. **Access the Application**
   - Open your browser and navigate to:
   - `http://localhost:8080/melodyscheduler/` (or your app name)

#### Option 2: Using IDE (Eclipse/IntelliJ IDEA)

1. **Import the Project**
   - File → Import → Existing Projects
   - Select the project directory

2. **Configure Tomcat Server**
   - Add Tomcat as a server in your IDE
   - Configure the project to run on Tomcat

3. **Compile Java Classes**
   - The IDE will automatically compile the Java classes

4. **Run the Application**
   - Right-click on the project → Run As → Run on Server
   - Select your Tomcat server

## 🎮 How to Use

### First Time Setup

1. **Access the Landing Page**
   - Navigate to `http://localhost:8080/melodyscheduler/`
   - You'll see the beautiful home page with feature overview

2. **Register a New Account**
   - Click "Register" button
   - Fill in: Name, Email, Bio (optional), Password
   - Click "Create Account"

3. **Login**
   - Use the demo account: `demo@melody.com` / `demo123`
   - Or login with your newly created account

### Using the Application

#### Managing Playlists
1. Navigate to **Playlists** from the menu
2. Create a new playlist with name and description
3. Edit or delete existing playlists
4. Click "View Songs" to manage songs in a playlist

#### Managing Songs
1. From a playlist, click "View Songs"
2. Add songs with: Title, Artist, Duration, Spotify URI
3. Play songs using the embedded Spotify player
4. Edit or remove songs as needed

**Finding Spotify URIs:**
- Open Spotify web/desktop app
- Right-click on a song → Share → Copy Spotify URI
- Paste the URI (format: `spotify:track:xxxxx`)

#### Managing Schedules
1. Navigate to **Schedules** from the menu
2. Create schedules with: Title, Date, Time range, Category, Color
3. View today's schedules and upcoming ones
4. Edit or delete schedules as needed

#### Dashboard Overview
- See statistics: Total playlists, schedules, today's tasks
- Quick access to recent playlists
- View today's and upcoming schedules
- Listen to featured Spotify playlists

## 🎨 Design Highlights

- **Modern Gradient Backgrounds**: Purple to pink gradients with floating animations
- **Glass Morphism**: Translucent cards with backdrop blur effects
- **Smooth Animations**: Fade-in, slide, and scale animations on all elements
- **Color-Coded Schedules**: Visual categorization with customizable colors
- **Responsive Grid Layouts**: Adapts to any screen size
- **Interactive Elements**: Hover effects, button animations, form validation

## 💾 Data Storage

Currently uses **in-memory storage** with `HashMap` for demonstration purposes. The data includes:
- Demo user: `demo@melody.com` / `demo123`
- Sample playlists and songs
- Example schedules

**For Production**: Replace `DatabaseHelper.java` with actual database connections (MySQL, PostgreSQL, etc.)

## 🔧 Customization

### Changing Colors
Edit `css/style.css` and modify CSS variables:
```css
:root {
    --primary: #6C5CE7;
    --secondary: #00B894;
    --accent: #FD79A8;
    /* ... */
}
```

### Adding New Features
1. Create model class in `WEB-INF/classes/`
2. Add CRUD methods to `DatabaseHelper.java`
3. Create JSP page for UI
4. Add navigation link in navbar

## 📊 CRUD Operations Summary

| Feature | Create | Read | Update | Delete | Total |
|---------|--------|------|--------|--------|-------|
| Users | ✅ | ✅ | ✅ | ✅ | 4 |
| Playlists | ✅ | ✅ | ✅ | ✅ | 4 |
| Songs | ✅ | ✅ | ✅ | ✅ | 4 |
| Schedules | ✅ | ✅ | ✅ | ✅ | 4 |
| **Total CRUD Operations** | | | | | **16** |

## 🐛 Troubleshooting

### Java Classes Not Compiling
```powershell
# Make sure you're in the classes directory
cd WEB-INF/classes
javac -cp . *.java
```

### Tomcat Port Already in Use
- Change the port in Tomcat's `server.xml`
- Or stop the process using port 8080

### JSP Pages Not Loading
- Ensure all `.java` files are compiled (`.class` files exist)
- Check Tomcat logs in `logs/catalina.out`
- Verify `web.xml` is properly configured

### Spotify Player Not Working
- Check if Spotify URI is correct format: `spotify:track:xxxxx`
- Ensure you have internet connection
- Some tracks may not be embeddable due to region restrictions

## 📝 Technologies Used

- **JSP (Java Server Pages)**: Dynamic web page generation
- **Java**: Server-side logic and data management
- **HTML5**: Modern semantic markup
- **CSS3**: Advanced styling with gradients, animations, flexbox, grid
- **JavaScript**: Client-side interactivity
- **Spotify Web API**: Music player integration
- **Apache Tomcat**: JSP/Servlet container

## 👨‍💻 Author

**Nadya Zafira**
- Student ID: 5025231310
- Course: EF234301 Web Programming - Q2
- Repository: EF234301_WebPro_Q2_5025231310_Nadya-Zafira

## 📄 License

This project is created for educational purposes as part of the Web Programming course.

## 🎉 Acknowledgments

- Beautiful gradient color schemes inspired by modern web design trends
- Spotify for music integration capabilities
- Apache Tomcat for JSP hosting

---

**Enjoy managing your music and schedule with MelodySchedule! 🎵📅**

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MelodySchedule - Music & Schedule Management</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="hero">
        <h1 class="hero-title">🎵 MelodySchedule</h1>
        <p class="hero-subtitle">Where Your Music Meets Your Schedule</p>
        <p style="color: rgba(255,255,255,0.9); font-size: 18px; margin-bottom: 40px;">
            Organize your day while enjoying your favorite tunes from Spotify
        </p>
        <div class="btn-group" style="justify-content: center;">
            <a href="login.jsp" class="btn btn-primary" style="font-size: 20px; padding: 15px 40px;">Login</a>
            <a href="register.jsp" class="btn btn-secondary" style="font-size: 20px; padding: 15px 40px;">Register</a>
        </div>
    </div>
    
    <div class="container">
        <div class="grid grid-3">
            <div class="card" style="text-align: center;">
                <div style="font-size: 60px; margin-bottom: 20px;">🎧</div>
                <h3 style="margin-bottom: 15px;">Manage Playlists</h3>
                <p style="color: #636E72;">Create and organize your music collections with Spotify integration</p>
            </div>
            
            <div class="card" style="text-align: center;">
                <div style="font-size: 60px; margin-bottom: 20px;">📅</div>
                <h3 style="margin-bottom: 15px;">Schedule Tasks</h3>
                <p style="color: #636E72;">Plan your day with a beautiful calendar and task manager</p>
            </div>
            
            <div class="card" style="text-align: center;">
                <div style="font-size: 60px; margin-bottom: 20px;">✨</div>
                <h3 style="margin-bottom: 15px;">All-in-One</h3>
                <p style="color: #636E72;">Enjoy music while staying productive with your schedule</p>
            </div>
        </div>
        
        <div class="card mt-30" style="text-align: center;">
            <h2 class="card-header">Features</h2>
            <div class="grid grid-2">
                <div style="padding: 20px;">
                    <h4 style="margin-bottom: 10px;">✓ User Management</h4>
                    <p style="color: #636E72;">Create account, login, update profile</p>
                </div>
                <div style="padding: 20px;">
                    <h4 style="margin-bottom: 10px;">✓ Playlist Management</h4>
                    <p style="color: #636E72;">Create, read, update, delete playlists</p>
                </div>
                <div style="padding: 20px;">
                    <h4 style="margin-bottom: 10px;">✓ Song Management</h4>
                    <p style="color: #636E72;">Add, view, edit, remove songs</p>
                </div>
                <div style="padding: 20px;">
                    <h4 style="margin-bottom: 10px;">✓ Schedule Management</h4>
                    <p style="color: #636E72;">Plan daily activities and tasks</p>
                </div>
            </div>
        </div>
    </div>
    
    <script src="js/script.js"></script>
</body>
</html>

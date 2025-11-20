<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%!
    // Declare LoadClasses for use in this JSP
    private Object callLoadClasses(String method, Class<?>[] paramTypes, Object[] params) throws Exception {
        Class<?> loadClassesClass = Class.forName("LoadClasses");
        java.lang.reflect.Method m = loadClassesClass.getMethod(method, paramTypes);
        return m.invoke(null, params);
    }
%>
<%
    Integer userId = (Integer) session.getAttribute("userId");
    String userName = (String) session.getAttribute("userName");
    
    if (userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    int playlistCount = 0;
    int scheduleCount = 0;
    
    try {
        java.util.List<?> playlists = (java.util.List<?>) callLoadClasses("getPlaylistsByUserId", new Class[]{int.class}, new Object[]{userId});
        java.util.List<?> schedules = (java.util.List<?>) callLoadClasses("getSchedulesByUserId", new Class[]{int.class}, new Object[]{userId});
        
        playlistCount = playlists != null ? playlists.size() : 0;
        scheduleCount = schedules != null ? schedules.size() : 0;
    } catch (Exception e) {
        // Handle error silently
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - MelodySchedule</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <nav class="navbar">
            <div class="navbar-brand">MelodySchedule</div>
            <ul class="navbar-menu">
                <li><a href="dashboard.jsp">Dashboard</a></li>
                <li><a href="playlists.jsp">Playlists</a></li>
                <li><a href="schedules.jsp">Schedules</a></li>
                <li><a href="profile.jsp">Profile</a></li>
                <li><a href="logout.jsp">Logout</a></li>
            </ul>
        </nav>
        
        <div class="card mb-30">
            <h1 style="font-size: 36px; margin-bottom: 10px;">Welcome back, <%= userName %>!</h1>
            <p style="color: #636E72; font-size: 18px;">
                Here's your music and schedule overview for today
            </p>
        </div>
        
        <!-- Stats Cards -->
        <div class="grid grid-3 mb-30">
            <div class="card" style="background: linear-gradient(135deg, #667EEA 0%, #764BA2 100%); color: white;">
                <div style="font-size: 48px; font-weight: bold;"><%= playlistCount %></div>
                <div style="font-size: 18px; opacity: 0.9;">Total Playlists</div>
            </div>
            
            <div class="card" style="background: linear-gradient(135deg, #F093FB 0%, #F5576C 100%); color: white;">
                <div style="font-size: 48px; font-weight: bold;"><%= scheduleCount %></div>
                <div style="font-size: 18px; opacity: 0.9;">Total Schedules</div>
            </div>
            
            <div class="card" style="background: linear-gradient(135deg, #4FACFE 0%, #00F2FE 100%); color: white;">
                <div style="font-size: 48px; font-weight: bold;"><%= 0 %></div>
                <div style="font-size: 18px; opacity: 0.9;">Today's Tasks</div>
            </div>
        </div>
        
        <!-- Main Dashboard -->
        <div class="dashboard">
            <!-- Music Section -->
            <div class="card">
                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px;">
                    <h2 class="card-header" style="margin: 0;">Music Playlists</h2>
                    <a href="playlists.jsp" class="btn btn-primary btn-small">Manage</a>
                </div>
                
                <% if (playlistCount == 0) { %>
                    <div class="empty-state">
                        <div class="empty-state-icon">🎧</div>
                        <div class="empty-state-text">No playlists yet</div>
                        <p style="margin-bottom: 20px;">Start by creating your first playlist!</p>
                        <a href="playlists.jsp" class="btn btn-primary">Create Playlist</a>
                    </div>
                <% } else { %>
                    <p style="color: #636E72;">You have <%= playlistCount %> playlist(s). Go to Playlists to view and manage them.</p>
                    <a href="playlists.jsp" class="btn btn-primary mt-20">View All Playlists</a>
                <% } %>
                
                <!-- Featured Spotify Player -->
                <div class="card mt-30" style="background: linear-gradient(135deg, rgba(30, 215, 96, 0.1) 0%, rgba(29, 185, 84, 0.1) 100%);">
                    <h3 style="margin-bottom: 15px;">🎧 Featured: Spotify Discover Weekly</h3>
                    <iframe style="border-radius:12px" 
                            src="https://open.spotify.com/embed/playlist/37i9dQZEVXcJZyENOWUFo7?utm_source=generator" 
                            width="100%" height="380" frameBorder="0" allowfullscreen="" 
                            allow="autoplay; clipboard-write; encrypted-media; fullscreen; picture-in-picture" 
                            loading="lazy"></iframe>
                </div>
            </div>
            
            <!-- Schedule Section -->
            <div class="card">
                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px;">
                    <h2 class="card-header" style="margin: 0;">Your Schedules</h2>
                    <a href="schedules.jsp" class="btn btn-secondary btn-small">Manage</a>
                </div>
                
                <% if (scheduleCount == 0) { %>
                    <div class="empty-state">
                        <div class="empty-state-icon">📆</div>
                        <div class="empty-state-text">No schedules yet</div>
                        <p style="margin-bottom: 20px;">Plan your day with schedules!</p>
                        <a href="schedules.jsp" class="btn btn-secondary">Create Schedule</a>
                    </div>
                <% } else { %>
                    <p style="color: #636E72;">You have <%= scheduleCount %> schedule(s). Go to Schedules to view and manage them.</p>
                    <a href="schedules.jsp" class="btn btn-secondary mt-20">View All Schedules</a>
                <% } %>
            </div>
        </div>
        
        <!-- Quick Actions -->
        <div class="card mt-30" style="text-align: center;">
            <h2 class="card-header">Quick Actions</h2>
            <div class="btn-group" style="justify-content: center; flex-wrap: wrap;">
                <a href="playlists.jsp" class="btn btn-primary">Create Playlist</a>
                <a href="schedules.jsp" class="btn btn-secondary">Add Schedule</a>
                <a href="profile.jsp" class="btn btn-info">Edit Profile</a>
            </div>
        </div>
    </div>
    
    <script src="js/script.js"></script>
</body>
</html>

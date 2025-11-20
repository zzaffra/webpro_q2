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
    if (userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String success = null;
    String error = null;
    
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String action = request.getParameter("action");
        
        try {
            if ("create".equals(action)) {
                String name = request.getParameter("name");
                String description = request.getParameter("description");
                String date = java.time.LocalDate.now().toString();
                
                if (name != null && !name.isEmpty()) {
                    Object result = callLoadClasses("createPlaylist", 
                        new Class[]{int.class, String.class, String.class, String.class}, 
                        new Object[]{userId, name, description, date});
                    if (result != null) {
                        success = "Playlist created successfully!";
                    } else {
                        error = "Failed to create playlist";
                    }
                } else {
                    error = "Playlist name cannot be empty";
                }
            } else if ("update".equals(action)) {
                int playlistId = Integer.parseInt(request.getParameter("playlistId"));
                String name = request.getParameter("name");
                String description = request.getParameter("description");
                
                Boolean result = (Boolean) callLoadClasses("updatePlaylist", 
                    new Class[]{int.class, String.class, String.class}, 
                    new Object[]{playlistId, name, description});
                
                if (result) {
                    success = "Playlist updated successfully!";
                } else {
                    error = "Failed to update playlist";
                }
            } else if ("delete".equals(action)) {
                int playlistId = Integer.parseInt(request.getParameter("playlistId"));
                
                Boolean result = (Boolean) callLoadClasses("deletePlaylist", 
                    new Class[]{int.class}, 
                    new Object[]{playlistId});
                
                if (result) {
                    success = "Playlist deleted successfully!";
                } else {
                    error = "Failed to delete playlist";
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            error = "Error: " + e.getMessage() + " (Check server logs)";
        }
    }
    
    java.util.List<?> playlists = (java.util.List<?>) callLoadClasses("getPlaylistsByUserId", 
        new Class[]{int.class}, new Object[]{userId});
    
    String editId = request.getParameter("edit");
    Object editPlaylist = null;
    if (editId != null) {
        editPlaylist = callLoadClasses("getPlaylistById", 
            new Class[]{int.class}, new Object[]{Integer.parseInt(editId)});
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Playlists - MelodySchedule</title>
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
        
        <% if (success != null) { %>
            <div class="alert alert-success"><%= success %></div>
        <% } %>
        
        <% if (error != null) { %>
            <div class="alert alert-error"><%= error %></div>
        <% } %>
        
        <div class="grid grid-2">
            <!-- Create Playlist Form -->
            <div class="card">
                <h2 class="card-header">Create New Playlist</h2>
                
                <form method="POST" action="playlists.jsp">
                    <input type="hidden" name="action" value="create">
                    
                    <div class="form-group">
                        <label class="form-label">Playlist Name</label>
                        <input type="text" name="name" class="form-control" 
                               placeholder="e.g., Morning Vibes" required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">Description</label>
                        <textarea name="description" class="form-control" 
                                  placeholder="What's this playlist about?" 
                                  rows="4"></textarea>
                    </div>
                    
                    <div class="btn-group">
                        <button type="submit" class="btn btn-primary">
                            Create Playlist
                        </button>
                    </div>
                </form>
            </div>
            
            <!-- All Playlists -->
            <div class="card">
                <h2 class="card-header">My Playlists (<%= playlists.size() %>)</h2>
                
                <% if (playlists == null || playlists.isEmpty()) { %>
                    <div class="empty-state">
                        <div class="empty-state-icon">🎵</div>
                        <div class="empty-state-text">No playlists yet</div>
                        <p>Create your first playlist to get started!</p>
                    </div>
                <% } else { %>
                    <div style="max-height: 600px; overflow-y: auto;">
                        <% for (Object playlist : playlists) { 
                            try {
                                Object playlistName = callLoadClasses("getPlaylistName", new Class[]{Object.class}, new Object[]{playlist});
                                Object playlistDesc = callLoadClasses("getPlaylistDescription", new Class[]{Object.class}, new Object[]{playlist});
                                Object playlistDate = callLoadClasses("getPlaylistCreatedDate", new Class[]{Object.class}, new Object[]{playlist});
                                Object playlistId = callLoadClasses("getPlaylistId", new Class[]{Object.class}, new Object[]{playlist});
                        %>
                            <div class="playlist-item" style="margin-bottom: 15px; padding: 15px; background: rgba(255,255,255,0.1); border-radius: 8px;">
                                <div class="playlist-title"><%= playlistName %></div>
                                <div class="playlist-description" style="font-size: 0.9em; margin: 5px 0;"><%= playlistDesc %></div>
                                <div class="playlist-meta" style="font-size: 0.85em; margin: 5px 0;">Created: <%= playlistDate %></div>
                                <div class="btn-group mt-20" style="margin-top: 10px;">
                                    <a href="songs.jsp?playlistId=<%= playlistId %>" class="btn btn-info btn-small">
                                        View Songs
                                    </a>
                                    <a href="playlists.jsp?edit=<%= playlistId %>" class="btn btn-secondary btn-small">
                                        Edit
                                    </a>
                                    <form method="POST" action="playlists.jsp" style="display: inline;" 
                                          onsubmit="return confirm('Delete this playlist and all its songs?');">
                                        <input type="hidden" name="action" value="delete">
                                        <input type="hidden" name="playlistId" value="<%= playlistId %>">
                                        <button type="submit" class="btn btn-danger btn-small">Delete</button>
                                    </form>
                                </div>
                            </div>
                        <% 
                            } catch(Exception e) { 
                                out.println("Error loading playlist: " + e.getMessage());
                            }
                        } %>
                    </div>
                <% } %>
            </div>
        </div>
    </div>
    
    <script src="js/script.js"></script>
</body>
</html>

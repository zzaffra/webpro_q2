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
    
    String playlistIdParam = request.getParameter("playlistId");
    if (playlistIdParam == null) {
        response.sendRedirect("playlists.jsp");
        return;
    }
    
    int playlistId = Integer.parseInt(playlistIdParam);
    Object playlist = null;
    
    try {
        playlist = callLoadClasses("getPlaylistById", new Class[]{int.class}, new Object[]{playlistId});
        
        if (playlist == null) {
            response.sendRedirect("playlists.jsp");
            return;
        }
        
        int playlistUserId = (Integer) callLoadClasses("getPlaylistUserId", new Class[]{Object.class}, new Object[]{playlist});
        if (playlistUserId != userId) {
            response.sendRedirect("playlists.jsp");
            return;
        }
    } catch (Exception e) {
        response.sendRedirect("playlists.jsp");
        return;
    }
    
    String success = null;
    String error = null;
    
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String action = request.getParameter("action");
        
        try {
            if ("create".equals(action)) {
                String title = request.getParameter("title");
                String artist = request.getParameter("artist");
                String spotifyUri = request.getParameter("spotifyUri");
                String durationStr = request.getParameter("duration");
                int duration = (durationStr != null && !durationStr.isEmpty()) ? Integer.parseInt(durationStr) : 0;
                
                if (title != null && !title.isEmpty()) {
                    callLoadClasses("createSong", 
                        new Class[]{int.class, String.class, String.class, String.class, int.class}, 
                        new Object[]{playlistId, title, artist, spotifyUri != null ? spotifyUri : "", duration});
                    success = "Song added successfully!";
                }
            } else if ("update".equals(action)) {
                int songId = Integer.parseInt(request.getParameter("songId"));
                String title = request.getParameter("title");
                String artist = request.getParameter("artist");
                String spotifyUri = request.getParameter("spotifyUri");
                String durationStr = request.getParameter("duration");
                int duration = (durationStr != null && !durationStr.isEmpty()) ? Integer.parseInt(durationStr) : 0;
                
                Boolean result = (Boolean) callLoadClasses("updateSong", 
                    new Class[]{int.class, String.class, String.class, String.class, int.class}, 
                    new Object[]{songId, title, artist, spotifyUri != null ? spotifyUri : "", duration});
                
                if (result) {
                    success = "Song updated successfully!";
                } else {
                    error = "Failed to update song";
                }
            } else if ("delete".equals(action)) {
                int songId = Integer.parseInt(request.getParameter("songId"));
                
                Boolean result = (Boolean) callLoadClasses("deleteSong", 
                    new Class[]{int.class}, 
                    new Object[]{songId});
                
                if (result) {
                    success = "Song deleted successfully!";
                } else {
                    error = "Failed to delete song";
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            error = "Error: " + e.getMessage();
        }
    }
    
    java.util.List<?> songs = (java.util.List<?>) callLoadClasses("getSongsByPlaylistId", 
        new Class[]{int.class}, new Object[]{playlistId});
    
    String editId = request.getParameter("edit");
    Object editSong = null;
    if (editId != null) {
        editSong = callLoadClasses("getSongById", 
            new Class[]{int.class}, new Object[]{Integer.parseInt(editId)});
    }
    
    String playlistName = "";
    String playlistDesc = "";
    try {
        playlistName = (String) callLoadClasses("getPlaylistName", new Class[]{Object.class}, new Object[]{playlist});
        playlistDesc = (String) callLoadClasses("getPlaylistDescription", new Class[]{Object.class}, new Object[]{playlist});
    } catch (Exception e) {}
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Song Management - MelodySchedule</title>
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
        
        <div class="card mb-20">
            <a href="playlists.jsp" style="color: #6C5CE7; text-decoration: none; font-weight: 600;">
                ← Back to Playlists
            </a>
            <h2 class="card-header" style="margin-top: 15px;">🎵 <%= playlistName %></h2>
            <p style="color: #636E72; margin-bottom: 10px;"><%= playlistDesc %></p>
            <p style="color: #95A5A6; font-size: 14px;"><%= songs.size() %> songs</p>
        </div>
        
        <% if (success != null) { %>
            <div class="alert alert-success"><%= success %></div>
        <% } %>
        
        <% if (error != null) { %>
            <div class="alert alert-error"><%= error %></div>
        <% } %>
        
        <div class="grid grid-2">
            <div class="card">
                <h2 class="card-header">
                    <%= editSong != null ? "Edit Song" : "Add New Song" %>
                </h2>
                
                <form method="POST" action="songs.jsp?playlistId=<%= playlistId %>" id="songForm">
                    <input type="hidden" name="action" value="<%= editSong != null ? "update" : "create" %>">
                    <input type="hidden" name="spotifyUri" id="spotifyUri" value="">
                    <input type="hidden" name="duration" id="duration" value="">
                    
                    <% if (editSong != null) { 
                        try {
                            Object songId = callLoadClasses("getSongId", new Class[]{Object.class}, new Object[]{editSong});
                    %>
                        <input type="hidden" name="songId" value="<%= songId %>">
                    <% 
                        } catch(Exception e) { }
                    } %>
                    
                    <div class="form-group">
                        <label class="form-label">Song Title</label>
                        <input type="text" name="title" class="form-control" id="songTitle"
                               placeholder="e.g., Blinding Lights" 
                               value="<% if (editSong != null) { try { Object title = callLoadClasses("getSongTitle", new Class[]{Object.class}, new Object[]{editSong}); out.print(title); } catch(Exception e){} } %>" required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">Artist</label>
                        <input type="text" name="artist" class="form-control" id="songArtist"
                               placeholder="e.g., The Weeknd" 
                               value="<% if (editSong != null) { try { Object artist = callLoadClasses("getSongArtist", new Class[]{Object.class}, new Object[]{editSong}); out.print(artist); } catch(Exception e){} } %>" required>
                    </div>
                    
                    <div class="form-group">
                        <button type="button" class="btn btn-info" onclick="autoSearchSpotify()">
                            🎵 Link to Spotify Automatically
                        </button>
                        <small style="color: #95A5A6; display: block; margin-top: 10px;" id="searchStatus"></small>
                    </div>
                    
                    <div class="btn-group">
                        <button type="submit" class="btn btn-primary" onclick="return validateAndSubmit(event)">
                            <%= editSong != null ? "Update Song" : "Add Song" %>
                        </button>
                        <% if (editSong != null) { %>
                            <a href="songs.jsp?playlistId=<%= playlistId %>" class="btn btn-secondary">Cancel</a>
                        <% } %>
                    </div>
                </form>
            </div>
            
            <div class="card">
                <h2 class="card-header">Songs in This Playlist</h2>
                
                <% if (songs == null || songs.isEmpty()) { %>
                    <div class="empty-state">
                        <div class="empty-state-icon">🎼</div>
                        <div class="empty-state-text">No songs yet</div>
                        <p>Add your first song to this playlist!</p>
                    </div>
                <% } else { %>
                    <div style="max-height: 600px; overflow-y: auto;">
                        <% for (Object song : songs) { 
                            try {
                                Object songTitle = callLoadClasses("getSongTitle", new Class[]{Object.class}, new Object[]{song});
                                Object songArtist = callLoadClasses("getSongArtist", new Class[]{Object.class}, new Object[]{song});
                                Object songDuration = callLoadClasses("getSongDuration", new Class[]{Object.class}, new Object[]{song});
                                Object songId = callLoadClasses("getSongId", new Class[]{Object.class}, new Object[]{song});
                                Object spotifyUri = callLoadClasses("getSongSpotifyUri", new Class[]{Object.class}, new Object[]{song});
                        %>
                            <div class="song-item" style="margin-bottom: 15px; padding: 15px; background: rgba(255,255,255,0.1); border-radius: 8px;">
                                <div class="song-info">
                                    <div class="song-title"><%= songTitle %></div>
                                    <div class="song-artist" style="font-size: 0.9em; color: #95A5A6;"><%= songArtist %></div>
                                </div>
                                <div class="song-duration" style="font-size: 0.85em; color: #95A5A6;">Duration: <%= songDuration %>s</div>
                                <div class="btn-group" style="margin-top: 10px;">
                                    <% if (spotifyUri != null && !spotifyUri.toString().isEmpty()) { %>
                                        <a href="#" onclick="playSpotify('<%= spotifyUri %>', '<%= songTitle %>', '<%= songArtist %>'); return false;" 
                                           class="btn btn-info btn-small">▶ Play</a>
                                    <% } %>
                                    <a href="songs.jsp?playlistId=<%= playlistId %>&edit=<%= songId %>" 
                                       class="btn btn-secondary btn-small">Edit</a>
                                    <form method="POST" action="songs.jsp?playlistId=<%= playlistId %>" style="display: inline;" 
                                          onsubmit="return confirm('Delete this song?');">
                                        <input type="hidden" name="action" value="delete">
                                        <input type="hidden" name="songId" value="<%= songId %>">
                                        <button type="submit" class="btn btn-danger btn-small">Delete</button>
                                    </form>
                                </div>
                            </div>
                        <% 
                            } catch(Exception e) { 
                                out.println("Error loading song: " + e.getMessage());
                            }
                        } %>
                    </div>
                    
                    <div class="card mt-30" style="background: rgba(108, 92, 231, 0.1);">
                        <h3 style="margin-bottom: 15px;">🎧 Now Playing</h3>
                        <div id="spotifyPlayer">
                            <p style="color: #636E72;">Click "Play" on any song to start listening</p>
                        </div>
                    </div>
                <% } %>
            </div>
        </div>
    </div>
    
    <script src="js/script.js"></script>
    <script>
        // Validate and auto-link before submit
        async function validateAndSubmit(event) {
            event.preventDefault();
            
            const title = document.getElementById('songTitle').value;
            const artist = document.getElementById('songArtist').value;
            const spotifyUri = document.getElementById('spotifyUri').value;
            
            if (!title || !artist) {
                alert('Please enter both title and artist');
                return false;
            }
            
            // If no Spotify link yet, auto-link first
            if (!spotifyUri) {
                await autoSearchSpotify();
                // After auto-search, submit if we got a link
                setTimeout(() => {
                    if (document.getElementById('spotifyUri').value) {
                        document.getElementById('songForm').submit();
                    }
                }, 500);
                return false;
            }
            
            // Already has link, submit directly
            return true;
        }
        
        // Auto-search and link to Spotify
        async function autoSearchSpotify() {
            const title = document.getElementById('songTitle').value;
            const artist = document.getElementById('songArtist').value;
            const statusEl = document.getElementById('searchStatus');
            
            if (!title || !artist) {
                statusEl.style.color = '#E74C3C';
                statusEl.textContent = '❌ Please enter both title and artist';
                return;
            }
            
            statusEl.textContent = '⏳ Linking to Spotify...';
            statusEl.style.color = '#6C5CE7';
            
            try {
                const searchQuery = encodeURIComponent(`${title} ${artist}`);
                
                // Try Spotify Web API with CORS proxy
                try {
                    const corsProxy = 'https://api.allorigins.win/raw?url=';
                    const spotifyUrl = `https://api.spotify.com/v1/search?q=${searchQuery}&type=track&limit=1`;
                    
                    const apiResponse = await fetch(corsProxy + encodeURIComponent(spotifyUrl));
                    
                    if (apiResponse.ok) {
                        const data = await apiResponse.json();
                        
                        if (data.tracks && data.tracks.items.length > 0) {
                            const track = data.tracks.items[0];
                            document.getElementById('spotifyUri').value = track.uri;
                            document.getElementById('duration').value = Math.floor(track.duration_ms / 1000);
                            
                            statusEl.style.color = '#27AE60';
                            statusEl.textContent = `✅ Linked: "${track.name}" by ${track.artists[0].name} - Ready to add!`;
                            console.log('Successfully linked track:', track.uri);
                            return;
                        }
                    }
                } catch (apiError) {
                    console.warn('API search failed, using fallback:', apiError);
                }
                
                // Fallback: Create Spotify direct URI using common format
                // This works with Spotify's open.spotify.com embed and direct linking
                const spotifyUri = `spotify:track:${searchQuery}`;
                document.getElementById('spotifyUri').value = spotifyUri;
                document.getElementById('duration').value = '0';
                
                statusEl.style.color = '#F39C12';
                statusEl.textContent = `⚠️ Using Spotify search mode - Ready to add!`;
                console.log('Using fallback search URI:', spotifyUri);
                
            } catch (error) {
                console.error('Spotify link error:', error);
                
                const searchQuery = encodeURIComponent(`${title} ${artist}`);
                const spotifyUri = `spotify:search:${title}%20${artist}`;
                document.getElementById('spotifyUri').value = spotifyUri;
                document.getElementById('duration').value = '0';
                
                statusEl.style.color = '#F39C12';
                statusEl.textContent = `⚠️ Using Spotify search - Ready to add!`;
            }
        }
        
        function playSpotify(uri, title, artist) {
            if (!uri || uri.trim() === '') {
                alert('No Spotify link available for this song');
                return;
            }
            
            console.log('Playing URI:', uri);
            
            const statusEl = document.getElementById('spotifyPlayer');
            let trackId = null;
            
            // Handle spotify:track:XXXXXX format
            if (uri.includes('spotify:track:')) {
                trackId = uri.split('spotify:track:')[1];
                trackId = trackId.split(/[\s?&]/)[0];
                
                // Filter out common words to avoid treating them as track IDs
                if (trackId && trackId.length > 20) {
                    trackId = null; // Too long, probably search query
                }
            } 
            // Handle open.spotify.com/track/XXXXXX format
            else if (uri.includes('/track/')) {
                const parts = uri.split('/track/')[1];
                trackId = parts.split(/[\s?&]/)[0];
            }
            
            console.log('Extracted track ID:', trackId);
            
            if (trackId && trackId.length > 0 && trackId.length <= 22) {
                // Valid track ID format - embed player
                const embedUrl = `https://open.spotify.com/embed/track/` + trackId;
                console.log('Embed URL:', embedUrl);
                
                statusEl.innerHTML = '<h4 style="margin-bottom: 15px;">🎵 ' + title + ' - ' + artist + '</h4>' +
                    '<iframe src="' + embedUrl + '" width="100%" height="380" frameborder="0" ' +
                    'allowtransparency="true" allow="autoplay; clipboard-write; encrypted-media; fullscreen; picture-in-picture" ' +
                    'loading="lazy" style="border-radius: 15px;"></iframe>';
            } else {
                // Search URI or no valid track ID - create search player
                const searchQuery = title + ' ' + artist;
                const spotifySearchUrl = `https://open.spotify.com/search/` + encodeURIComponent(searchQuery);
                
                statusEl.innerHTML = '<h4 style="margin-bottom: 15px;">🎵 ' + title + ' - ' + artist + '</h4>' +
                    '<div style="padding: 20px; background: rgba(108, 92, 231, 0.1); border-radius: 8px; text-align: center;">' +
                    '<p style="color: #636E72; margin-bottom: 10px;">🔗 Spotify Search Mode</p>' +
                    '<p style="color: #95A5A6; font-size: 0.9em; margin-bottom: 15px;">Click to search and play on Spotify</p>' +
                    '<a href="' + spotifySearchUrl + '" target="_blank" style="display: inline-block; padding: 10px 20px; text-decoration: none; border-radius: 5px; background: #1DB954; color: white; font-weight: bold;">' +
                    '▶ Open in Spotify' +
                    '</a></div>';
            }
        }
    </script>
</body>
</html>

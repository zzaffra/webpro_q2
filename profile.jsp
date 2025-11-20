<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.io.*" %>
<%!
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
    
    String userName = (String) session.getAttribute("userName");
    Object user = null;
    
    try {
        user = callLoadClasses("getUserById", new Class[]{int.class}, new Object[]{userId});
        if (user != null && userName == null) {
            userName = (String) callLoadClasses("getUserName", new Class[]{Object.class}, new Object[]{user});
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    
    String success = null;
    String error = null;
    
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String action = request.getParameter("action");
        
        try {
            if ("update".equals(action)) {
                String name = request.getParameter("name");
                String email = request.getParameter("email");
                String studentId = request.getParameter("studentId");
                String city = request.getParameter("city");
                String profilePicture = request.getParameter("profilePicture");
                
                if (profilePicture == null || profilePicture.isEmpty()) {
                    try {
                        Object currentPic = callLoadClasses("getUserProfilePicture", new Class[]{Object.class}, new Object[]{user});
                        profilePicture = (currentPic != null) ? currentPic.toString() : "";
                    } catch (Exception e2) {
                        profilePicture = "";
                    }
                }
                
                Boolean result = (Boolean) callLoadClasses("updateUserProfile", 
                    new Class[]{int.class, String.class, String.class, String.class, String.class, String.class}, 
                    new Object[]{userId, name, email, studentId, city, profilePicture});
                
                if (result) {
                    // Reload user data to get updated values
                    try {
                        user = callLoadClasses("getUserById", new Class[]{int.class}, new Object[]{userId});
                        Object newUserName = callLoadClasses("getUserName", new Class[]{Object.class}, new Object[]{user});
                        session.setAttribute("userName", newUserName);
                        success = "✅ Profile updated successfully!";
                    } catch (Exception verifyEx) {
                        verifyEx.printStackTrace();
                    }
                } else {
                    error = "❌ Failed to update profile";
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            error = "Error: " + e.getMessage();
        }
    }
    
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile - MelodySchedule</title>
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
        
        <div class="grid grid-2">
            <div class="card">
                <h2 class="card-header">Your Profile</h2>
                
                <div style="text-align: center; margin-bottom: 30px;">
                    <div style="width: 120px; height: 120px; border-radius: 50%; background: var(--gradient-1); 
                                display: flex; align-items: center; justify-content: center; margin: 0 auto 20px; 
                                font-size: 48px; color: white; font-weight: bold; overflow: hidden;">
                        <% 
                            try { 
                                Object userProfilePicture = callLoadClasses("getUserProfilePicture", new Class[]{Object.class}, new Object[]{user});
                                String profilePicUrl = (userProfilePicture != null && !userProfilePicture.toString().isEmpty()) ? userProfilePicture.toString() : null;
                                if (profilePicUrl != null) {
                                    out.print("<img src='" + profilePicUrl + "' style='width: 100%; height: 100%; object-fit: cover;' alt='Profile'>");
                                } else {
                                    Object displayUserName = callLoadClasses("getUserName", new Class[]{Object.class}, new Object[]{user});
                                    String firstLetter = displayUserName.toString().substring(0, 1).toUpperCase();
                                    out.print(firstLetter);
                                }
                            } catch(Exception e){ 
                                try {
                                    Object altDisplayUserName = callLoadClasses("getUserName", new Class[]{Object.class}, new Object[]{user});
                                    String firstLetter = altDisplayUserName.toString().substring(0, 1).toUpperCase();
                                    out.print(firstLetter);
                                } catch(Exception e2) {}
                            } 
                        %>
                    </div>
                    <h3><% try { Object profileUserName = callLoadClasses("getUserName", new Class[]{Object.class}, new Object[]{user}); out.print(profileUserName); } catch(Exception e){} %></h3>
                    <p style="color: #636E72;"><% try { Object profileUserEmail = callLoadClasses("getUserEmail", new Class[]{Object.class}, new Object[]{user}); out.print(profileUserEmail); } catch(Exception e){} %></p>
                    <p style="color: #636E72; font-size: 14px;"><% try { Object profileUserStudentId = callLoadClasses("getUserStudentId", new Class[]{Object.class}, new Object[]{user}); if(profileUserStudentId != null && !profileUserStudentId.toString().isEmpty()) out.print("Student ID: " + profileUserStudentId); } catch(Exception e){} %></p>
                    <p style="color: #636E72; font-size: 14px;"><% try { Object profileUserCity = callLoadClasses("getUserCity", new Class[]{Object.class}, new Object[]{user}); if(profileUserCity != null && !profileUserCity.toString().isEmpty()) out.print("📍 " + profileUserCity); } catch(Exception e){} %></p>
                </div>
                
                <div style="padding: 20px; background: rgba(108, 92, 231, 0.1); border-radius: 15px;">
                    <h4 style="margin-bottom: 10px;">Bio</h4>
                    <p style="color: #636E72;">
                        <% try { 
                            Object userBio = callLoadClasses("getUserBio", new Class[]{Object.class}, new Object[]{user});
                            if (userBio != null && !userBio.toString().isEmpty()) {
                                out.print(userBio);
                            } else {
                                out.print("No bio added yet");
                            }
                        } catch(Exception e){ out.print("No bio added yet"); } %>
                    </p>
                </div>
            </div>
            
            <div class="card">
                <h2 class="card-header">Edit Profile</h2>
                
                <% if (success != null) { %>
                    <div class="alert alert-success"><%= success %></div>
                <% } %>
                
                <% if (error != null) { %>
                    <div class="alert alert-error"><%= error %></div>
                <% } %>
                
                <form method="POST" action="profile.jsp" enctype="multipart/form-data">
                    <input type="hidden" name="action" value="update">
                    
                    <div class="form-group">
                        <label class="form-label">Full Name</label>
                        <input type="text" name="name" class="form-control" value="<% try { Object formUserName = callLoadClasses("getUserName", new Class[]{Object.class}, new Object[]{user}); out.print(formUserName); } catch(Exception e){} %>" required>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Student ID</label>
                        <input type="text" name="studentId" class="form-control" value="<% try { Object formStudentId = callLoadClasses("getUserStudentId", new Class[]{Object.class}, new Object[]{user}); if(formStudentId != null) out.print(formStudentId); } catch(Exception e){} %>">
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">Email Address</label>
                        <input type="email" name="email" class="form-control" value="<% try { Object formUserEmail = callLoadClasses("getUserEmail", new Class[]{Object.class}, new Object[]{user}); out.print(formUserEmail); } catch(Exception e){} %>" required>
                    </div>

                    <div class="form-group">
                        <label class="form-label">City</label>
                        <input type="text" name="city" class="form-control" value="<% try { Object formUserCity = callLoadClasses("getUserCity", new Class[]{Object.class}, new Object[]{user}); if(formUserCity != null) out.print(formUserCity); } catch(Exception e){} %>">
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">Profile Picture URL</label>
                        <input type="text" name="profilePicture" class="form-control" placeholder="Enter image URL" value="<% try { Object formUserPic = callLoadClasses("getUserProfilePicture", new Class[]{Object.class}, new Object[]{user}); if(formUserPic != null) out.print(formUserPic); } catch(Exception e){} %>">
                        <small style="color: #636E72;">Paste image URL (e.g., https://example.com/image.jpg)</small>
                    </div>
                    
                    <button type="submit" class="btn btn-primary" style="width: 100%;">
                        Update Profile
                    </button>
                </form>
            </div>
        </div>
    </div>
    
    <script src="js/script.js"></script>
</body>
</html>

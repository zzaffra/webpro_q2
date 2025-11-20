<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%!
    // Declare LoadClasses for use in this JSP
    private Object callLoadClasses(String method, Class<?>[] paramTypes, Object[] params) throws Exception {
        Class<?> loadClassesClass = Class.forName("LoadClasses");
        java.lang.reflect.Method m = loadClassesClass.getMethod(method, paramTypes);
        return m.invoke(null, params);
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - MelodySchedule</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <%
        String error = null;
        String success = null;
        if ("POST".equalsIgnoreCase(request.getMethod())) {
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            String confirmPassword = request.getParameter("confirmPassword");
            String name = request.getParameter("name");
            String bio = request.getParameter("bio");
            
            if (email != null && password != null && confirmPassword != null && name != null) {
                try {
                    if (!password.equals(confirmPassword)) {
                        error = "Passwords do not match";
                    } else {
                        Object existingUser = callLoadClasses("getUserByEmail", new Class[]{String.class}, new Object[]{email});
                        if (existingUser != null) {
                            error = "Email already registered";
                        } else {
                            callLoadClasses("createUser", new Class[]{String.class, String.class, String.class, String.class}, 
                                          new Object[]{email, password, name, bio != null ? bio : ""});
                            success = "Account created successfully! Please login.";
                        }
                    }
                } catch (Exception e) {
                    error = "Registration error: " + e.getMessage();
                }
            }
        }
    %>
    
    <div class="auth-container">
        <div class="auth-card">
            <div class="auth-header">
                <h1 class="auth-title">Join MelodySchedule! 🎉</h1>
                <p class="auth-subtitle">Create your account to get started</p>
            </div>
            
            <% if (error != null) { %>
                <div class="alert alert-error">
                    <%= error %>
                </div>
            <% } %>
            
            <% if (success != null) { %>
                <div class="alert alert-success">
                    <%= success %>
                </div>
            <% } %>
            
            <form method="POST" action="register.jsp">
                <div class="form-group">
                    <label class="form-label">Full Name</label>
                    <input type="text" name="name" class="form-control" placeholder="John Doe" required>
                </div>
                
                <div class="form-group">
                    <label class="form-label">Email Address</label>
                    <input type="email" name="email" class="form-control" placeholder="your@email.com" required>
                </div>
                
                <div class="form-group">
                    <label class="form-label">Bio (Optional)</label>
                    <textarea name="bio" class="form-control" placeholder="Tell us about yourself..." rows="3"></textarea>
                </div>
                
                <div class="form-group">
                    <label class="form-label">Password</label>
                    <input type="password" name="password" class="form-control" placeholder="Create a password" required>
                </div>
                
                <div class="form-group">
                    <label class="form-label">Confirm Password</label>
                    <input type="password" name="confirmPassword" class="form-control" placeholder="Confirm your password" required>
                </div>
                
                <button type="submit" class="btn btn-primary" style="width: 100%; margin-bottom: 15px;">
                    Create Account
                </button>
                
                <div style="text-align: center; color: #636E72;">
                    Already have an account? <a href="login.jsp" style="color: #6C5CE7; font-weight: 600;">Login here</a>
                </div>
            </form>
            
            <div style="text-align: center; margin-top: 20px;">
                <a href="index.jsp" class="btn btn-secondary">Back to Home</a>
            </div>
        </div>
    </div>
    
    <script src="js/script.js"></script>
</body>
</html>

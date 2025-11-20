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
    <title>Login - MelodySchedule</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <%
        String error = null;
        if ("POST".equalsIgnoreCase(request.getMethod())) {
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            
            if (email != null && password != null) {
                try {
                    Object user = callLoadClasses("getUserByEmail", new Class[]{String.class}, new Object[]{email});
                    if (user != null) {
                        String dbPassword = (String) callLoadClasses("getUserPassword", new Class[]{Object.class}, new Object[]{user});
                        if (dbPassword != null && dbPassword.equals(password)) {
                            int userId = (Integer) callLoadClasses("getUserId", new Class[]{Object.class}, new Object[]{user});
                            String userName = (String) callLoadClasses("getUserName", new Class[]{Object.class}, new Object[]{user});
                            session.setAttribute("userId", userId);
                            session.setAttribute("userName", userName);
                            response.sendRedirect("dashboard.jsp");
                            return;
                        } else {
                            error = "Invalid email or password";
                        }
                    } else {
                        error = "Invalid email or password";
                    }
                } catch (Exception e) {
                    error = "Login error: " + e.getMessage();
                }
            }
        }
    %>
    
    <div class="auth-container">
        <div class="auth-card">
            <div class="auth-header">
                <h1 class="auth-title">Welcome Back! 🎵</h1>
                <p class="auth-subtitle">Login to access your music and schedule</p>
            </div>
            
            <% if (error != null) { %>
                <div class="alert alert-error">
                    <%= error %>
                </div>
            <% } %>
            
            <form method="POST" action="login.jsp">
                <div class="form-group">
                    <label class="form-label">Email Address</label>
                    <input type="email" name="email" class="form-control" placeholder="your@email.com" required>
                </div>
                
                <div class="form-group">
                    <label class="form-label">Password</label>
                    <input type="password" name="password" class="form-control" placeholder="Enter your password" required>
                </div>
                
                <button type="submit" class="btn btn-primary" style="width: 100%; margin-bottom: 15px;">
                    Login
                </button>
                
                <div style="text-align: center; color: #636E72;">
                    Don't have an account? <a href="register.jsp" style="color: #6C5CE7; font-weight: 600;">Register here</a>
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

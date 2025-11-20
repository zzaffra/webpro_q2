<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Error - MelodySchedule</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="auth-container">
        <div class="auth-card" style="text-align: center;">
            <div style="font-size: 80px; margin-bottom: 20px;">😕</div>
            <h1 class="auth-title">Oops! Something went wrong</h1>
            <p class="auth-subtitle" style="margin-bottom: 30px;">
                We encountered an error while processing your request.
            </p>
            
            <% if (exception != null) { %>
                <div style="background: rgba(255, 107, 107, 0.1); padding: 20px; border-radius: 15px; margin-bottom: 30px;">
                    <p style="color: #D63031; font-weight: 600;">
                        Error: <%= exception.getMessage() != null ? exception.getMessage() : "Unknown error" %>
                    </p>
                </div>
            <% } %>
            
            <div class="btn-group" style="justify-content: center;">
                <a href="javascript:history.back()" class="btn btn-secondary">Go Back</a>
                <a href="dashboard.jsp" class="btn btn-primary">Go to Dashboard</a>
                <a href="index.jsp" class="btn btn-info">Go Home</a>
            </div>
        </div>
    </div>
    
    <script src="js/script.js"></script>
</body>
</html>

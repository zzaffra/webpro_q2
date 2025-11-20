<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%!
    private Object callLoadClasses(String method, Class<?>[] paramTypes, Object[] params) throws Exception {
        Class<?> loadClassesClass = Class.forName("LoadClasses");
        java.lang.reflect.Method m = loadClassesClass.getMethod(method, paramTypes);
        return m.invoke(null, params);
    }
%>
<%
    String output = "";
    String testEmail = "demo@melody.com";
    String testPassword = "demo123";
    
    try {
        output += "===== LOGIN TEST =====\n\n";
        
        output += "Testing with:\n";
        output += "  Email: " + testEmail + "\n";
        output += "  Password: " + testPassword + "\n\n";
        
        // Try to get user by email
        output += "1. Looking up user by email...\n";
        Object user = callLoadClasses("getUserByEmail", new Class[]{String.class}, new Object[]{testEmail});
        output += "   User found: " + (user != null) + "\n\n";
        
        if (user != null) {
            output += "2. Getting password from database...\n";
            Object dbPassword = callLoadClasses("getUserPassword", new Class[]{Object.class}, new Object[]{user});
            output += "   DB Password: " + dbPassword + "\n";
            output += "   Input Password: " + testPassword + "\n";
            output += "   Match: " + testPassword.equals(dbPassword) + "\n\n";
            
            if (testPassword.equals(dbPassword)) {
                output += "3. Getting user details...\n";
                Object userId = callLoadClasses("getUserId", new Class[]{Object.class}, new Object[]{user});
                Object userName = callLoadClasses("getUserName", new Class[]{Object.class}, new Object[]{user});
                output += "   User ID: " + userId + "\n";
                output += "   User Name: " + userName + "\n\n";
                
                output += "✅ LOGIN SUCCESSFUL\n";
            } else {
                output += "❌ PASSWORD MISMATCH\n";
            }
        } else {
            output += "❌ USER NOT FOUND\n";
        }
        
    } catch (Exception e) {
        output += "ERROR: " + e.getMessage() + "\n";
        e.printStackTrace(System.out);
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Login Test</title>
    <style>
        body { font-family: monospace; padding: 20px; background: #f0f0f0; }
        pre { background: white; padding: 20px; border-radius: 5px; }
    </style>
</head>
<body>
    <h1>Demo Account Login Test</h1>
    <pre><%= output %></pre>
</body>
</html>

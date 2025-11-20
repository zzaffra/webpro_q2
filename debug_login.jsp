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
        output += "===== DETAILED LOGIN DEBUG =====\n\n";
        
        output += "Step 1: Testing reflection initialization\n";
        try {
            Class<?> loadClasses = Class.forName("LoadClasses");
            output += "  ✓ LoadClasses class found\n";
        } catch (Exception e) {
            output += "  ✗ LoadClasses class NOT FOUND: " + e.getMessage() + "\n";
        }
        
        output += "\nStep 2: Calling getUserByEmail(\"" + testEmail + "\")\n";
        Object user = null;
        try {
            user = callLoadClasses("getUserByEmail", new Class[]{String.class}, new Object[]{testEmail});
            output += "  Result: " + (user != null ? "User found ✓" : "User NOT found ✗") + "\n";
        } catch (Exception e) {
            output += "  ERROR: " + e.getMessage() + "\n";
            e.printStackTrace(System.out);
        }
        
        if (user != null) {
            output += "\nStep 3: Getting password from user object\n";
            try {
                Object dbPassword = callLoadClasses("getUserPassword", new Class[]{Object.class}, new Object[]{user});
                output += "  Database password: " + dbPassword + "\n";
                output += "  Input password: " + testPassword + "\n";
                output += "  Passwords match: " + testPassword.equals(dbPassword) + " " + (testPassword.equals(dbPassword) ? "✓" : "✗") + "\n";
            } catch (Exception e) {
                output += "  ERROR getting password: " + e.getMessage() + "\n";
                e.printStackTrace(System.out);
            }
            
            output += "\nStep 4: Getting user ID\n";
            try {
                Object userId = callLoadClasses("getUserId", new Class[]{Object.class}, new Object[]{user});
                output += "  User ID: " + userId + " ✓\n";
            } catch (Exception e) {
                output += "  ERROR: " + e.getMessage() + "\n";
            }
            
            output += "\nStep 5: Getting user name\n";
            try {
                Object userName = callLoadClasses("getUserName", new Class[]{Object.class}, new Object[]{user});
                output += "  User name: " + userName + " ✓\n";
            } catch (Exception e) {
                output += "  ERROR: " + e.getMessage() + "\n";
            }
            
            output += "\n✅ LOGIN SHOULD WORK\n";
        } else {
            output += "\n❌ USER NOT FOUND - Check if DatabaseHelper initialization is correct\n";
        }
        
    } catch (Exception e) {
        output += "FATAL ERROR: " + e.getMessage() + "\n";
        e.printStackTrace(System.out);
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Login Debug</title>
    <style>
        body { font-family: monospace; padding: 20px; background: #f0f0f0; }
        pre { background: white; padding: 20px; border-radius: 5px; white-space: pre-wrap; }
    </style>
</head>
<body>
    <h1>Login Chain Debug</h1>
    <pre><%= output %></pre>
</body>
</html>

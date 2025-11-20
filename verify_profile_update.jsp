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
        userId = 1;
        session.setAttribute("userId", userId);
    }
    
    String output = "";
    
    try {
        output += "===== PROFILE UPDATE FORM TEST =====\n\n";
        
        // Simulate form submission with sample data
        String name = "John Doe Updated";
        String email = "john@melody.com";
        String studentId = "1234567890";
        String city = "Surabaya";
        String profilePicture = "";
        
        output += "SUBMITTED DATA:\n";
        output += "  Name: " + name + "\n";
        output += "  Email: " + email + "\n";
        output += "  StudentID: " + studentId + "\n";
        output += "  City: " + city + "\n";
        output += "  ProfilePicture: (empty)\n\n";
        
        output += "CALLING updateUserProfile:\n";
        Boolean result = (Boolean) callLoadClasses("updateUserProfile", 
            new Class[]{int.class, String.class, String.class, String.class, String.class, String.class}, 
            new Object[]{userId, name, email, studentId, city, profilePicture});
        
        output += "  Result: " + result + "\n\n";
        
        if (result) {
            output += "✅ SUCCESS - Update was saved!\n\n";
            
            // Reload and display saved data
            Object user = (Object) callLoadClasses("getUserById", new Class[]{int.class}, new Object[]{userId});
            Object savedName = callLoadClasses("getUserName", new Class[]{Object.class}, new Object[]{user});
            Object savedEmail = callLoadClasses("getUserEmail", new Class[]{Object.class}, new Object[]{user});
            Object savedStudentId = callLoadClasses("getUserStudentId", new Class[]{Object.class}, new Object[]{user});
            Object savedCity = callLoadClasses("getUserCity", new Class[]{Object.class}, new Object[]{user});
            
            output += "SAVED IN DATABASE:\n";
            output += "  Name: " + savedName + "\n";
            output += "  Email: " + savedEmail + "\n";
            output += "  StudentID: " + savedStudentId + "\n";
            output += "  City: " + savedCity + "\n";
        } else {
            output += "❌ FAILED - Update was not saved!\n";
        }
        
    } catch (Exception e) {
        output += "ERROR: " + e.getMessage() + "\n";
        e.printStackTrace(System.out);
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Profile Form Simulation</title>
    <style>
        body { font-family: monospace; padding: 20px; background: #f0f0f0; }
        pre { background: white; padding: 20px; border-radius: 5px; }
    </style>
</head>
<body>
    <h1>Profile Form Submission Test</h1>
    <pre><%= output %></pre>
</body>
</html>

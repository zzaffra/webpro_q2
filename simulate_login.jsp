<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Simulate login - set session attributes
    session.setAttribute("userId", 1);
    session.setAttribute("userName", "Demo User");
    
    // Redirect to profile
    response.sendRedirect("profile.jsp");
%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
</head>
<body>

<%@ include file="Admin_Nav.jsp" %>

<%
    String name = (session.getAttribute("user") != null) ? session.getAttribute("user").toString() : null;
    if (name != null) {
        out.print("<h3>Welcome, " + name + "</h3>");
    } else {
        out.print("<h3 style='color:red;'>No user session found. Please log in.</h3>");
    }
%>

</body>
</html>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="conn.Conn" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.io.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert Course</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<%
    String title = request.getParameter("title");
    String duration = request.getParameter("duration");
    String instructorname = request.getParameter("instructorname");
    String instructorcred = request.getParameter("instructorcred");
    String desc = request.getParameter("desc");
    String bio = request.getParameter("bio");
    String price = request.getParameter("price");
    String coursetag = request.getParameter("coursetag");
    String state = request.getParameter("state");

    int i = 0;

    try {
        Connection dbs = Conn.getConn();
        String q = "INSERT INTO addonlinecourse(title, duration, instructorname, instructorcred, `desc`, bio, price, coursetag, state) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        PreparedStatement ps = dbs.prepareStatement(q);
        ps.setString(1, title);
        ps.setString(2, duration);
        ps.setString(3, instructorname);
        ps.setString(4, instructorcred);
        ps.setString(5, desc);
        ps.setString(6, bio);
        ps.setString(7, price);
        ps.setString(8, coursetag);
        ps.setString(9, state);

        i = ps.executeUpdate();

        if (i > 0) {
            response.sendRedirect("showCourse.jsp");
        } else {
            RequestDispatcher rd = request.getRequestDispatcher("Course.jsp");
            rd.include(request, response);
        }
    } catch (Exception e) {
        out.println("<div class='container mt-5'><div class='alert alert-danger'>Error: " + e.getMessage() + "</div></div>");
        e.printStackTrace();
    }
%>

</body>
</html>

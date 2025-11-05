<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, conn.Conn" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Profile</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="container mt-5">
<%
    String email = (String) session.getAttribute("email");  // ✅ Email from session

    if (email != null) {
        try {
            Connection con = Conn.getConn();
            PreparedStatement ps = con.prepareStatement("SELECT * FROM admission WHERE email = ?");
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
%>
    <h2 class="mb-4">Student Profile</h2>
    <table class="table table-bordered">
        <tr><th>ID</th><td><%= rs.getInt("id") %></td></tr>
        <tr><th>Name</th><td><%= rs.getString("name") %></td></tr>
        <tr><th>Email</th><td><%= rs.getString("email") %></td></tr>
        <tr><th>Course</th><td><%= rs.getString("course") %></td></tr>
        <tr><th>Fees</th><td><%= rs.getString("fees") %></td></tr>
        <tr><th>Duration</th><td><%= rs.getString("duration") %></td></tr>
    </table>
<%
            } else {
                out.println("<div class='alert alert-warning'>No record found for email: " + email + "</div>");
            }

            rs.close();
            ps.close();
            con.close();
        } catch (Exception e) {
            out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
        }
    } else {
%>
    <div class='alert alert-warning'>Session expired or not found. Please <a href='..Admin/Admin_Login.jsp'>log in again</a>.</div>
<%
    }
%>
</body>
</html>

<%@ page import="java.sql.*" %>
<%@ page import="conn.Conn" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student List</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet"
          integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr"
          crossorigin="anonymous">
    
    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"
            integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q"
            crossorigin="anonymous"></script>

    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f5f8fa;
            margin: 0;
            padding: 0;
        }

        h2 {
            text-align: center;
            padding: 20px;
            color: #2c3e50;
        }

        .table-container {
            width: 100%;
            margin: 0 auto;
            overflow-x: auto;
            background: #ffffff;
            border-radius: 8px;
            padding: 10px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            white-space: nowrap;
            font-size: 13px;
            padding: 12px;
            text-align: center;
            vertical-align: middle;
        }

        th {
            background-color: #3498db;
            color: white;
            text-transform: uppercase;
        }

        tr:hover {
            background-color: #f2f2f2;
        }

        td:nth-child(5), td:nth-child(11) {
            max-width: 150px;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        td:last-child button {
            margin: 2px;
            width: 70px;
        }

        @media (max-width: 768px) {
            th, td {
                font-size: 12px;
                padding: 8px;
            }
        }
    </style>
</head>

<%@include file = "Admin_Nav.jsp" %>

<body>

<h2>Student Profiles</h2>

<div class="table-container">
<%
    try {
        Connection con = Conn.getConn();
        Statement stmt = con.createStatement();
        ResultSet rs = stmt.executeQuery("SELECT * FROM admission");
%>

<table class="table table-striped table-hover table-bordered table-sm">
    <thead>
        <tr>
            <th>Student Id</th>
            <th>UserName</th>
            <th>Password</th>
            <th>FullName</th>
            <th>Email</th>
            <th>Phone</th>
            <th>State</th>
            <th>Course</th>
            <th>Duration</th>
            <th>Fees</th>
            <th>Address</th>
            <th>Gender</th>
            <th>Actions</th>
        </tr>
    </thead>
    <tbody>
        <% while(rs.next()) { %>
        <tr>
            <td><%= rs.getString("stu_id") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getString("password") %></td>
            <td><%= rs.getString("fullname") %></td>
            <td><%= rs.getString("email") %></td>
            <td><%= rs.getString("phone") %></td>
            <td><%= rs.getString("state") %></td>
            <td><%= rs.getString("course") %></td>
            <td><%= rs.getString("duration") %></td>
            <td><%= rs.getString("fees") %></td>
            <td><%= rs.getString("address") %></td>
            <td><%= rs.getString("gender") %></td>
            <td>
              <a href="Update_Student.jsp?stu_id=<%= rs.getInt("stu_id") %>" class="btn btn-primary btn-sm me-2">Update</a>
    <a href="Delete_Student.jsp?stu_id=<%= rs.getInt("stu_id") %>" class="btn btn-danger btn-sm"
       onclick="return confirm('Are you sure you want to delete this student?');">Delete</a>
            </td>
        </tr>
        <% } %>
    </tbody>
</table>

<%
    } catch(Exception e) {
        out.println("<p style='color:red; text-align:center;'>Error: " + e.getMessage() + "</p>");
    }
%>
</div>

</body>
</html>

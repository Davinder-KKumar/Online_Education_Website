<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="conn.Conn" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Course List</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet" 
      integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr" 
      crossorigin="anonymous">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js" 
        integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q" 
        crossorigin="anonymous"></script>
        <%@include file = "Admin_Nav.jsp" %> 
</head>
<body>

<h2 class="text-center mt-4 mb-3">Course List</h2>

<div class="container">
    <table class="table table-bordered table-hover">
        <thead class="table-light">
            <tr>
                <th scope="col">ID</th>
                <th scope="col">Title</th>
                <th scope="col">Duration</th>
                <th scope="col">Instructor Name</th>
                <th scope="col">Instructor Credentials</th>
                <th scope="col">Instructor Bio</th>
                <th scope="col">Description</th>
                <th scope="col">Price</th>
                <th scope="col">Course Tag</th>
                <th scope="col">State</th>
                <th scope="col">Actions</th>
            </tr>
        </thead>
        <tbody>
        <%
        try {
            Connection dbs = Conn.getConn();
            String q = "SELECT * FROM addCourse";
            PreparedStatement ps = dbs.prepareStatement(q);
            ResultSet rs = ps.executeQuery();
            
            while(rs.next()) {
        %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getString("title") %></td>
                <td><%= rs.getString("duration") %></td>
                <td><%= rs.getString("instructorname") %></td>
                <td><%= rs.getString("instructorcred") %></td>
                <td><%= rs.getString("bio") %></td>
                <td><%= rs.getString("desc") %></td>
                <td><%= rs.getString("price") %></td>
                <td><%= rs.getString("coursetag") %></td>
                <td><%= rs.getString("state") %></td>
                <td>
                    <a href="editCourse.jsp?id=<%= rs.getInt("id") %>" class="btn btn-success btn-sm">Edit</a>
                    <a href="deleteCourse.jsp?id=<%= rs.getInt("id") %>" class="btn btn-danger btn-sm">Delete</a>
                </td>
            </tr>
        <%
            }
        } catch (Exception e) {
            out.println("<tr><td colspan='11' class='text-danger'>Error: " + e.getMessage() + "</td></tr>");
            e.printStackTrace();
        }
        %>
        </tbody>
    </table>

    <div class="text-end">
        <a href="Course.jsp" class="btn btn-warning">Add Course</a>
    </div>
</div>

</body>
</html>

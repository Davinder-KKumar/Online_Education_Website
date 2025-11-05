<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,java.util.*" %>
<%@ page import="conn.Conn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Placed Students</title>
    <link rel="stylesheet" href="../assets/css/bootstrap.min.css">
    <style>
        body {
            background-color: #f8f9fa;
        }
        .table-container {
            margin-top: 50px;
        }
        .table thead {
            background-color: #4c4cfc;
            color: #fff;
        }
        .btn-delete {
            background-color: #dc3545;
            color: white;
            border: none;
            padding: 5px 10px;
            border-radius: 4px;
        }
        .btn-delete:hover {
            background-color: #c82333;
        }
        .btn-update {
            background-color: #28a745;
            color: white;
            border: none;
            padding: 5px 10px;
            border-radius: 4px;
            margin-right: 5px;
        }
        .btn-update:hover {
            background-color: #218838;
        }
        img.student-img {
            width: 60px;
            height: 60px;
            object-fit: cover;
            border-radius: 50%;
        }
        .no-image {
            width: 60px;
            height: 60px;
            background-color: #eee;
            border-radius: 50%;
            display: inline-block;
            text-align: center;
            line-height: 60px;
        }
    </style>
</head>
<body>
<%@include file = "Admin_Nav.jsp" %>
<div class="container table-container">
    <h2 class="text-center mb-4">Placed Students List</h2>
    <table class="table table-bordered table-striped text-center">
        <thead>
            <tr>
                <th>ID</th>
                <th>Student Name</th>
                <th>Company</th>
                <th>Technology</th>
                <th>Package (LPA)</th>
                <th>Image</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
        <%
            Connection con = null;
            PreparedStatement ps = null;
            ResultSet rs = null;
            try {
                con = Conn.getConn();
                String query = "SELECT * FROM placed_students ORDER BY id";
                ps = con.prepareStatement(query);
                rs = ps.executeQuery();
                
                if(!rs.isBeforeFirst()) {
                    out.println("<tr><td colspan='7' class='text-center'>No placed students found</td></tr>");
                } else {
                    while(rs.next()) {
                        String imagePath = rs.getString("image_filename");
        %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getString("student_name") %></td>
                <td><%= rs.getString("company") %></td>
                <td><%= rs.getString("technology") %></td>
                <td><%= rs.getString("package") %></td>
                <td>
                    <% if(imagePath != null && !imagePath.isEmpty()) { %>
                        <img src="../Images/<%= imagePath %>" class="student-img" alt="Student Image">
                    <% } else { %>
                        <div class="no-image">No Image</div>
                    <% } %>
                </td>
                <td>
                    <!-- Update Button -->
                    <form action="${pageContext.request.contextPath}/Admin/UpdatePlacedStudent.jsp" method="get" style="display:inline-block;">
                        <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
                        <button type="submit" class="btn-update">Update</button>
                    </form>

                    <!-- Delete Button -->
                    <form action="${pageContext.request.contextPath}/Admin/DeletePlacedStudentServlet" method="post" style="display:inline-block;">
                        <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
                        <button type="submit" class="btn-delete" onclick="return confirm('Are you sure you want to delete this record?');">
                            Delete
                        </button>
                    </form>
                </td>
            </tr>
        <%
                    }
                }
            } catch(Exception e) {
                out.println("<tr><td colspan='7' class='text-danger'>Error loading data: "+e.getMessage()+"</td></tr>");
                e.printStackTrace();
            } finally {
                if(rs != null) try { rs.close(); } catch(Exception e){}
                if(ps != null) try { ps.close(); } catch(Exception e){}
                if(con != null) try { con.close(); } catch(Exception e){}
            }
        %>
        </tbody>
    </table>
</div>

<script src="../assets/js/bootstrap.min.js"></script>
<script src="../assets/js/jquery-3.6.0.min.js"></script>
<script>
    $(document).ready(function() {
        $('.btn-delete').click(function() {
            return confirm('Are you sure you want to delete this record?');
        });
    });
</script>
<%@include file = "../Footer.jsp" %>
</body>
</html>

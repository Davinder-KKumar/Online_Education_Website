<%@ page import="java.sql.*" %>
<%@ page import="conn.Conn" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Trainer Profiles - OnlineEdu</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">

    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f5f8fa;
        }

        h2 {
            text-align: center;
            padding: 30px 0 20px;
            font-weight: bold;
            color: #0d1b2a;
        }

        /* Table container */
        .table-container {
            max-width: 1100px;
            margin: 0 auto 50px;
            background: #ffffff;
            padding: 30px;
            border-radius: 16px;
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.08);
        }

        /* Table styles */
        table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            text-align: center;
        }

        thead th {
            background: #007bff;
            color: white;
            text-transform: uppercase;
            font-size: 15px;
            padding: 14px;
        }

        tbody td {
            padding: 16px;
            vertical-align: middle;
            color: #2c3e50;
            font-size: 15px;
        }

        tbody tr {
            border-bottom: 1px solid #f0f0f0;
            transition: 0.3s;
        }

        tbody tr:hover {
            background: #f8f9fa;
        }

        /* Image styling */
        img.trainer-img {
            width: 90px;
            height: 110px;
            object-fit: cover;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);
            display: block;
            margin: 0 auto;
            transition: transform 0.3s;
        }

        img.trainer-img:hover {
            transform: scale(1.05);
        }

        /* Responsive for mobile */
        @media (max-width: 768px) {
            thead {
                display: none;
            }
            table, tbody, tr, td {
                display: block;
                width: 100%;
            }
            tr {
                margin-bottom: 15px;
                background: #fff;
                border-radius: 8px;
                box-shadow: 0 2px 8px rgba(0,0,0,0.05);
                padding: 15px;
            }
            td {
                text-align: center;
                padding: 10px;
                font-size: 14px;
            }
            img.trainer-img {
                width: 70px;
                height: 90px;
            }
        }
    </style>
</head>

<body>

<%@ include file="Admin_Nav.jsp" %>

<h2>Trainer Profiles</h2>

<div class="table-container">
<%
    try {
        Connection con = Conn.getConn();
        Statement stmt = con.createStatement();
        ResultSet rs = stmt.executeQuery("SELECT * FROM trainer");
%>

    <table>
        <thead>
            <tr>
                <th>Name</th>
                <th>Skill</th>
                <th>Experience</th>
                <th>Image</th>
            </tr>
        </thead>
        <tbody>
        <%
            while(rs.next()) {
                String name = rs.getString("name");
                String skill = rs.getString("skill");
                String exp = rs.getString("exp");
                String filename = rs.getString("filename");
        %>
            <tr>
                <td><%= name %></td>
                <td><%= skill %></td>
                <td><%= exp %></td>
                <td>
                    <img src="<%= request.getContextPath() + "/Images/" + filename %>" 
                         alt="Trainer Image" 
                         class="trainer-img" />
                </td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>

<%
    } catch(Exception e) {
        out.println("<p class='text-danger text-center'>Error: " + e.getMessage() + "</p>");
    }
%>
</div>

</body>
</html>

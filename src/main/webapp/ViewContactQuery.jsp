<%@ page import="java.sql.*" %>
<%@ page import="conn.Conn" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Contact Us Queries</title>

    <!-- Website Template CSS -->
    <link rel="stylesheet" href="assets/css/bootstrap.min.css">
    <link rel="stylesheet" href="assets/css/owl.carousel.min.css">
    <link rel="stylesheet" href="assets/css/slicknav.css">
    <link rel="stylesheet" href="assets/css/animate.min.css">
    <link rel="stylesheet" href="assets/css/magnific-popup.css">
    <link rel="stylesheet" href="assets/css/fontawesome-all.min.css">
    <link rel="stylesheet" href="assets/css/themify-icons.css">
    <link rel="stylesheet" href="assets/css/slick.css">
    <link rel="stylesheet" href="assets/css/nice-select.css">
    <link rel="stylesheet" href="assets/css/style.css">

    <style>
        body {
            background: #f9f9f9;
        }
        h2 {
            text-align: center;
            margin: 40px 0 30px;
            color: #2c3e50;
            font-weight: 700;
        }
        .table-container {
            width: 90%;
            margin: auto;
            background: #ffffff;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        table th {
            background-color: #3498db;
            color: white;
            text-transform: uppercase;
            font-size: 14px;
        }
        table td {
            vertical-align: middle;
        }
        /* Beautiful Delete Button */
        .btn-delete {
            background: linear-gradient(45deg, #ff4b2b, #ff416c);
            color: white;
            border: none;
            padding: 8px 20px;
            font-size: 14px;
            font-weight: 600;
            border-radius: 30px;
            box-shadow: 0 4px 12px rgba(255, 65, 108, 0.4);
            transition: all 0.3s ease-in-out;
        }
        .btn-delete i {
            margin-right: 6px;
        }
        .btn-delete:hover {
            background: linear-gradient(45deg, #ff416c, #ff4b2b);
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(255, 65, 108, 0.6);
        }
    </style>
</head>
<body>

<%@ include file="Admin/Admin_Nav.jsp" %>

<div class="slider-area ">
    <div class="slider-height2 d-flex align-items-center">
        <div class="container">
            <div class="row">
                <div class="col-xl-12">
                    <div class="hero-cap hero-cap2 text-center">
                        <h2>Contact Us Queries</h2>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="table-container mt-5 mb-5">
    <table class="table table-hover align-middle text-center">
        <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Subject</th>
                <th>Message</th>
                <th>Date</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
        <%
            try {
                Connection con = Conn.getConn();
                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery("SELECT * FROM contact_us ORDER BY created_at DESC");

                while (rs.next()) {
                    int id = rs.getInt("id");
                    String name = rs.getString("name");
                    String email = rs.getString("email");
                    String subject = rs.getString("subject");
                    String message = rs.getString("message");
                    Timestamp createdAt = rs.getTimestamp("created_at");
        %>
            <tr>
                <td><%= id %></td>
                <td><%= name %></td>
                <td><%= email %></td>
                <td><%= subject %></td>
                <td><%= message %></td>
                <td><%= createdAt %></td>
                <td>
                    <form action="DeleteContactQuery.jsp" method="post" style="display:inline;">
                        <input type="hidden" name="id" value="<%= id %>">
                        <button type="submit" class="btn btn-delete"
                                onclick="return confirm('Are you sure you want to delete this query?');">
                            <i class="fas fa-trash-alt"></i> Delete
                        </button>
                    </form>
                </td>
            </tr>
        <%
                }
            } catch (Exception e) {
                out.println("<tr><td colspan='7' class='text-danger text-center'>Error: " + e.getMessage() + "</td></tr>");
                e.printStackTrace();
            }
        %>
        </tbody>
    </table>
</div>

<!-- JS Scripts -->
<script src="assets/js/vendor/jquery-1.12.4.min.js"></script>
<script src="assets/js/popper.min.js"></script>
<script src="assets/js/bootstrap.min.js"></script>
<script src="assets/js/jquery.slicknav.min.js"></script>
<script src="assets/js/owl.carousel.min.js"></script>
<script src="assets/js/slick.min.js"></script>
<script src="assets/js/wow.min.js"></script>
<script src="assets/js/animated.headline.js"></script>
<script src="assets/js/jquery.nice-select.min.js"></script>
<script src="assets/js/jquery.sticky.js"></script>
<script src="assets/js/jquery.magnific-popup.js"></script>
<script src="assets/js/main.js"></script>

</body>
</html>

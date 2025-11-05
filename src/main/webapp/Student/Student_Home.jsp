<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("email") == null) {
        response.sendRedirect("../Admin/Admin_Login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Student Home</title>

    <!-- CSS -->
    <link rel="stylesheet" href="../assets/css/bootstrap.min.css">
    <link rel="stylesheet" href="../assets/css/fontawesome-all.min.css">
    <link rel="stylesheet" href="../assets/css/themify-icons.css">
    <link rel="stylesheet" href="../assets/css/slicknav.css">
    <link rel="stylesheet" href="../assets/css/style.css">

    <style>
        /* --- Navbar Styling --- */
        .header-top {
            background: #fff;
            border-bottom: 1px solid #eee;
        }
        .header-top ul {
            list-style: none;
            padding: 0;
            margin: 0;
        }
        .header-top ul li a {
            color: #555;
            font-weight: 500;
            text-decoration: none;
        }
        .header-top ul li a:hover {
            color: #4c4cfc;
        }

        /* Sticky Navbar with Shrink Effect */
        .header-bottom {
            background: #fff;
            position: sticky;
            top: 0;
            z-index: 1020;
            transition: all 0.3s ease-in-out;
        }
        .header-bottom.shrink {
            padding: 5px 0;
            box-shadow: 0 2px 10px rgba(0,0,0,0.08);
        }
        .header-bottom img {
            transition: all 0.3s ease;
            max-height: 50px;
        }
        .header-bottom.shrink img {
            max-height: 35px;
        }

        /* Navigation Menu */
        .main-menu .nav-link {
            color: #222;
            font-weight: 600;
            padding: 10px 15px;
        }
        .main-menu .nav-link:hover {
            color: #4c4cfc;
        }

        /* Search Bar */
        .search-bar input {
            border: 1px solid #ddd;
            border-right: none;
        }
        .search-bar button {
            background-color: #2c2cff;
            color: #fff;
        }
    </style>
</head>
<body>

    <!-- Include Navbar -->
    <%@ include file="Student_Nav.jsp" %>

    <!-- Page Content -->
    <div class="container mt-5">
        <h1 class="mb-4">Welcome Student</h1>
        <%@ include file="Content.jsp" %>
    </div>

    <!-- JS -->
    <script src="../assets/js/vendor/jquery-1.12.4.min.js"></script>
    <script src="../assets/js/bootstrap.min.js"></script>
    <script src="../assets/js/jquery.slicknav.min.js"></script>
    <script src="../assets/js/main.js"></script>

    <!-- Shrink Navbar on Scroll -->
    <script>
        window.addEventListener('scroll', function () {
            const header = document.querySelector('.header-bottom');
            if (window.scrollY > 50) {
                header.classList.add('shrink');
            } else {
                header.classList.remove('shrink');
            }
        });
    </script>
</body>
</html>

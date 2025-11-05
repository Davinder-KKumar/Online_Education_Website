<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Page</title>

<!-- Required CSS -->
<link rel="stylesheet" href="assets/css/bootstrap.min.css">
<link rel="stylesheet" href="assets/css/style.css">

<!-- Preloader Styles -->
<style>
#preloader-active {
    position: fixed;
    left: 0;
    top: 0;
    z-index: 999999;
    width: 100%;
    height: 100%;
    background: #fff;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* Custom center form */
.login-container {
    max-width: 400px;
    margin: 60px auto;
    padding: 30px;
    border: 1px solid #dee2e6;
    border-radius: 10px;
    background-color: #f8f9fa;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
}

.login-container h2 {
    text-align: center;
    margin-bottom: 25px;
}

.login-container input[type="submit"] {
    width: 100%;
}
</style>

</head>
<body>
<%@ include file="NavBar.jsp" %>

<div class="login-container">
    <h2>Login Page</h2>
    <form action="SessionAction.jsp" method="post">
        <input type="email" name="email" placeholder="Email" class="form-control mb-3" required>
        <input type="password" name="pass" placeholder="Password" class="form-control mb-3" required>
        <input type="submit" class="btn btn-primary" value="Login">
    </form>
</div>

<!-- JS Libraries -->
<script src="assets/js/vendor/jquery-1.12.4.min.js"></script>
<script src="assets/js/bootstrap.min.js"></script>

</body>
</html>

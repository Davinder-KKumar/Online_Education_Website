<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr" crossorigin="anonymous">

    <style>
        body {
            background: linear-gradient(135deg, #e3f2fd, #ffffff);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', sans-serif;
        }

        .form-container {
            background-color: #1576;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0px 10px 25px rgba(0, 0, 0, 0.2);
            width: 100%;
            max-width: 500px;
        }

        h1 {
            font-weight: bold;
            color: #0d6efd;
        }

        .btn-success {
            background-color: #28a745;
            border: none;
        }

        .btn-success:hover {
            background-color: #218838;
        }
    </style>
</head>
<body><br><br>
<div class = "container">
<h1 class = "text-center">Session Example using JSP</h1>
<form action = "SessionAction.jsp" method = "post">
<div class = "form-floating mb-3">
<label for = "floatingInput">Email Address</label>
<input type = "email" class = "form-control id = "floatingInput" placeholder = "Enter your Email" name = "email" required>
</div>

<div class = "form-floating mb-3">
<label for = "floatingInput">Password</label>
<input type = "password" class = "form-control" id = "floatingInput" placeholder = "Enter you password" name = "pass" required>
</div>

<div class = form-floating mt-5>
<input type = "submit" class = "btn btn-primary" value = "Login">
</div>
</form>
</div>

</body>
</html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Upload Trainer</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet"
          integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr"
          crossorigin="anonymous">

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"
            integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q"
            crossorigin="anonymous"></script>

    <!-- Custom CSS -->
    <style>
        body {
            background: linear-gradient(to right, #f8f9fa, #e0f7fa);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .form-box {
            background-color: #ffffff;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
        }

        .form-label {
            font-weight: 600;
        }

        .btn-primary {
            background-color: #007bff;
            border: none;
        }

        .btn-primary:hover {
            background-color: #0056b3;
        }

        h4.title {
            font-size: 24px;
            font-weight: bold;
            color: #333333;
        }

        .link-style {
            text-decoration: none;
            font-weight: 600;
            color: #007bff;
        }

        .link-style:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
<%@include file = "Admin_Nav.jsp" %>
<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6 form-box">
            <h4 class="text-center title mb-4">Trainer Registration Form</h4>

            <form action="<%= request.getContextPath() %>/FileUploadServlet" method="post" enctype="multipart/form-data">

                <div class="mb-3">
                    <label class="form-label">Trainer Name</label>
                    <input type="text" name="name" class="form-control" required />
                </div>

                <div class="mb-3">
                    <label class="form-label">Technical Skills</label>
                    <input type="text" name="skill" class="form-control" required />
                </div>

                <div class="mb-3">
                    <label class="form-label">Experience</label>
                    <input type="text" name="exp" class="form-control" required />
                </div>

                <div class="mb-4">
                    <label class="form-label">Upload Image</label>
                    <input type="file" name="file" class="form-control" accept="image/*" required />
                </div>

                <div class="text-center">
                    <button type="submit" class="btn btn-primary w-100">Submit Trainer</button>
                </div>
            </form>

            <div class="text-center mt-4">
                <a href="viewAll.jsp" class="link-style"> View All Trainers</a>
            </div>
        </div>
    </div>
</div><br>
<%@include file = "../Footer.jsp" %>
</body>
</html>

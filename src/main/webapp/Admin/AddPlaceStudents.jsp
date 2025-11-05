<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Placed Student</title>
    <link rel="stylesheet" href="../assets/css/bootstrap.min.css">
</head>
<body class="container mt-5">
    <h2>Add Placed Student</h2>
   <form action="<%= request.getContextPath() %>/Admin/AddPlacedStudentServlet"
      method="post"
      enctype="multipart/form-data"
      class="mt-4">


        <div class="mb-3">
            <label class="form-label">Student Name:</label>
            <input type="text" name="studentName" class="form-control" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Company Name:</label>
            <input type="text" name="companyName" class="form-control" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Technology:</label>
            <input type="text" name="technology" class="form-control" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Package (in LPA):</label>
            <input type="text" name="packageOffered" class="form-control" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Student Image:</label>
            <input type="file" name="studentImage" class="form-control" accept="image/*" required>
        </div>

        <button type="submit" class="btn btn-primary">Add Student</button>
    </form>
</body>
</html>

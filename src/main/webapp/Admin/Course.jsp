<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Course Input Form</title>

<!-- Bootstrap 5 CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet"
      integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr" crossorigin="anonymous">

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q" crossorigin="anonymous"></script>

<style>
    body {
        background: linear-gradient(135deg, #f0f8ff, #ffffff);
        font-family: 'Segoe UI', sans-serif;
    }
    .card {
        box-shadow: 0 5px 15px rgba(0,0,0,0.15);
        border-radius: 15px;
    }
    .form-label {
        font-weight: 500;
    }
</style>
</head>

<%@ include file="Admin_Nav.jsp" %>

<body>
<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-lg-10">
            <form action="AddCourse.jsp" method="post">
                <div class="card">
                    <div class="card-header text-center bg-primary text-white">
                        <h4>Course Input Form</h4>
                    </div>

                    <div class="card-body">
                        <div class="row g-3">
                            <!-- Course Title -->
                            <div class="col-md-6">
                                <label for="title" class="form-label">Course Title:</label>
                                <select class="form-control" name="title" id="title">
                                    <option value="Java fullstack">Java FullStack</option>
                                    <option value="java">Java</option>
                                    <option value="python fullstack">Python FullStack</option>
                                    <option value="dotnet fullstack">DotNet FullStack</option>
                                    <option value="mern stack">Mern Stack</option>
                                    <option value="Mean stack">Mean Stack</option>
                                    <option value="php">Php FullStack</option>
                                    <option value="C#">C#</option>
                                    <option value="android">Android</option>
                                </select>
                            </div>

                            <!-- Duration -->
                            <div class="col-md-6">
                                <label for="duration" class="form-label">Duration:</label>
                                <select class="form-control" name="duration" id="duration">
                                    <option value="3 months">3 Months</option>
                                    <option value="6 months">6 Months</option>
                                    <option value="7 months">7 Months</option>
                                    <option value="1 Year">1 Year</option>
                                </select>
                            </div>

                            <!-- Instructor Name -->
                            <div class="col-md-6">
                                <label for="instructorname" class="form-label">Instructor Name:</label>
                                <input type="text" name="instructorname" id="instructorname" class="form-control" placeholder="Enter full name" required>
                            </div>

                            <!-- Instructor Credentials -->
                            <div class="col-md-6">
                                <label for="instructorcred" class="form-label">Instructor Credentials:</label>
                                <input type="text" name="instructorcred" id="instructorcred" class="form-control" placeholder="e.g., M.Tech, PhD" required>
                            </div>

                            <!-- Course Description -->
                            <div class="col-md-6">
                                <label for="desc" class="form-label">Course Description:</label>
                                <textarea name="desc" id="desc" class="form-control" placeholder="Enter brief course description" rows="3" required></textarea>
                            </div>

                            <!-- Instructor Bio -->
                            <div class="col-md-6">
                                <label for="bio" class="form-label">Instructor Bio:</label>
                                <textarea name="bio" id="bio" class="form-control" placeholder="Short bio of the instructor" rows="3" required></textarea>
                            </div>

                            <!-- Price -->
                            <div class="col-md-6">
                                <label for="price" class="form-label">Price:</label>
                                <input type="number" name="price" id="price" class="form-control" placeholder="Enter course price" required>
                            </div>

                            <!-- Course Tags -->
                            <div class="col-md-6">
                                <label for="coursetag" class="form-label">Course Tags / Categories:</label>
                                <input type="text" name="coursetag" id="coursetag" class="form-control" placeholder="e.g., Web, Backend, Database" required>
                            </div>

                            <!-- State -->
                            <div class="col-12">
                                <label for="state" class="form-label">State:</label>
                                <select class="form-control" name="state" id="state">
                                    <option value="Patna">Patna</option>
                                    <option value="Jaipur">Jaipur</option>
                                    <option value="Delhi">Delhi</option>
                                    <option value="Chandigarh">Chandigarh</option>
                                    <option value="Haryana">Haryana</option>
                                </select>
                            </div>

                            <!-- Submit Button -->
                            <div class="col-12 text-center mt-4">
                                <button type="submit" class="btn btn-success px-5">Submit</button>
                            </div>
                        </div>
                    </div>

                    <div class="card-footer text-center text-muted">
                        &copy; 2025 YourCompany. All rights reserved.
                    </div>
                </div>
            </form>
        </div>
    </div>
</div>
</body>
</html>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
 <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet"
          integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr"
          crossorigin="anonymous">

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"
            integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q"
            crossorigin="anonymous"></script>
            <%@include file = "Admin_Nav.jsp" %>
</head>
<body>
<div class = "d-flex justify-content-center align-items-center min-vh-100">
    <form action="Admission_Table.jsp" method="post" class="container">
        <div class="card ">
            <div class="card-header text-center bg-light">
                <h4>Admission Form</h4>
            </div>

            <div class="card-body">
                <div class="row g-3">
                   
                    <div class="col-md-6">
                        <label for="user" class="form-label">Username:</label>
                        <input type="text" name="user" id="user" class="form-control" placeholder="Enter username" required>
                    </div>
                    <div class="col-md-6">
                        <label for="pass" class="form-label">Password:</label>
                        <input type="password" name="pass" id="pass" class="form-control" placeholder="Enter password" required>
                    </div>

                   
                    <div class="col-md-6">
                        <label for="fullname" class="form-label">Full Name:</label>
                        <input type="text" name="fullname" id="fullname" class="form-control" placeholder="Enter full name" required>
                    </div>
                    <div class="col-md-6">
                        <label for="email" class="form-label">Email:</label>
                        <input type="email" name="email" id="email" class="form-control" placeholder="Enter email" required>
                    </div>

                   
                    <div class="col-md-6">
                        <label for="phone" class="form-label">Phone:</label>
                        <input type="text" name="phone" id="phone" class="form-control" placeholder="Enter phone number" required>
                    </div>
                    <div class="col-md-6">
                        <label for="state" class="form-label">State:</label>
                        <select class="form-control" name="state" id="state">
                            <option value="Patna">Patna</option>
                            <option value="Jaipur">Jaipur</option>
                            <option value="Delhi">Delhi</option>
                            <option value="Chandigarh">Chandigarh</option>
                            <option value="Haryana">Haryana</option>
                        </select>
                    </div>
                    
                    <div class="col-md-6">
                        <label for="state" class="form-label">Course:</label>
                        <select class="form-control" name="course" id="state">
                            <option value="java">JAVA</option>
                            <option value="java full stack">JAVA FULL STACK</option>
                            <option value="mern stack">MERN STACK</option>
                            <option value="mean stack">MEAN STACK</option>
                            <option value="php">PHP</option>
                             <option value="python full stack">PYTHON FULL STACK</option>
                              <option value="c#">C#</option>
                              <option value="android">ANDROID</option>
                              <option value="dotnet full stack">DOTNET FULL STACK</option>
                              <option value="android">Android</option>
                        </select>
                    </div>
                  
                  <div class="col-md-6">
                        <label for="duration" class="form-label">Duration:</label>
                        <select class="form-control" name="duration" id="duration">
                            <option value="1yrs">1 Year</option>
                            <option value="6months">6 Months</option>
                            <option value="7months">7 Months</option>
                            <option value="9months">9 Months</option>
                        </select>
                    </div>
                    
                     <div class="col-md-6">
                        <label for="fees" class="form-label">Fees:</label>
                        <select class="form-control" name="fees" id="fees">
                            <option value="20000">20000</option>
                            <option value="30000">30000</option>
                            <option value="40000">40000</option>
                            <option value="15000">15000</option>
                            <option value="25000">25000</option>
                        </select>
                    </div>
                    
                    <div class="col-md-6">
                        <label for="id" class="form-label">ID*:</label>
                         <input class="form-control" type="number" name="id" id="id" placeholder = "Enter Student Id" required>
                    </div>
                    
                    <div class="col-12">
                        <label for="address" class="form-label">Address:</label>
                        <textarea name="address" id="address" class="form-control" placeholder="Enter your address" rows="3" required></textarea>
                    </div>

                   
                    <div class="col-12">
                        <label class="form-label d-block mb-2">Gender:</label>
                        <div class="form-check form-check-inline">
                            <input class="form-check-input" type="radio" name="gender" id="genderMale" value="Male" required>
                            <label class="form-check-label" for="genderMale">Male</label>
                        </div>
                        <div class="form-check form-check-inline">
                            <input class="form-check-input" type="radio" name="gender" id="genderFemale" value="Female">
                            <label class="form-check-label" for="genderFemale">Female</label>
                        </div>
                        <div class="form-check form-check-inline">
                            <input class="form-check-input" type="radio" name="gender" id="genderOther" value="Other">
                            <label class="form-check-label" for="genderOther">Other</label>
                        </div>
                    </div>

                   
                    <div class="col-12 mt-4">
                        <button type="submit" class="btn btn-primary">Signup</button>
                    </div>
                </div>
            </div>

            <div class="card-footer text-center text-muted">
                &copy; 2025 YourCompany. All rights reserved.
            </div>
        </div>
    </form>
    </div>

</body>
</html>
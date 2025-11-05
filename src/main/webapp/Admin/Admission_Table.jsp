<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="conn.Conn" %>
<%@ page import = "java.io.PrintWriter"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admission Form Submission</title>
</head>
<body>
<%
String user = request.getParameter("user");
String pass = request.getParameter("pass");
String fname = request.getParameter("fullname");
String email = request.getParameter("email");
String phone = request.getParameter("phone");
String course = request.getParameter("course");
String duration = request.getParameter("duration");
String fees = request.getParameter("fees");
double fee = Double.parseDouble(fees);
String id = request.getParameter("id");
int stuId = Integer.parseInt(id);  // Correctly parsing stu_id as integer
String state = request.getParameter("state");
String address = request.getParameter("address");
String gender = request.getParameter("gender");

try {
    Connection dbs = Conn.getConn(); 
    String q = "INSERT INTO admission(name, password, fullname, email, phone, course, duration, fees, stu_id, state, address, gender) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
    PreparedStatement ps = dbs.prepareStatement(q);
    ps.setString(1, user);
    ps.setString(2, pass);
    ps.setString(3, fname);
    ps.setString(4, email);
    ps.setString(5, phone);
    ps.setString(6, course);
    ps.setString(7, duration);
    ps.setDouble(8, fee);     // Use setDouble for fee
    ps.setInt(9, stuId);      // Use setInt for stu_id
    ps.setString(10, state);
    ps.setString(11, address);
    ps.setString(12, gender);

    int i = ps.executeUpdate();

    if (i > 0) {
        response.sendRedirect("View_Student_Data.jsp");
    } else {
        out.println("<h3 class='text-danger'>Registration failed. Please try again.</h3>");
        RequestDispatcher rd = request.getRequestDispatcher("Admission_Form.jsp");
        rd.include(request, response);
    }

    ps.close();
    dbs.close();

} catch (Exception e) {
    out.println("<h3 class='text-danger'>Exception: " + e.getMessage() + "</h3>");
    e.printStackTrace();
}
%>
</body>
</html>

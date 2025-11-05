<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="conn.Conn" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login Action</title>
</head>
<body>

<%
    response.setContentType("text/html;charset=UTF-8");

    String email = request.getParameter("email");
    String pass = request.getParameter("pass");

    if (email == null || pass == null || email.trim().isEmpty() || pass.trim().isEmpty()) {
        out.println("<h3 class='text-center text-danger'>Email or Password cannot be empty.</h3>");
        out.println("<div class='text-center'><a href='Admin_Login.jsp'>Back to Login</a></div>");
        return;
    }

    email = email.trim();
    pass = pass.trim();

    if (email.equals("admin@gmail.com") && pass.equals("123")) {
        session.setAttribute("user", email);
        response.sendRedirect("Admin/Admin.jsp");
        return;
    } else {
        try {
            Connection dbs = Conn.getConn(); 

            // ✅ Use your actual table name here
            String q = "SELECT * FROM admission WHERE email = ? AND password = ?";
            PreparedStatement ps = dbs.prepareStatement(q);
            ps.setString(1, email);
            ps.setString(2, pass);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                session.setAttribute("email", email);
                response.sendRedirect("Student/Student_Home.jsp");
                return;
            } else {
                out.println("<h3 class='text-center text-danger'>Wrong Email or Password!</h3>");
                out.println("<div class='text-center'><a href='Admin_Login.jsp'>Try Again</a></div>");
            }

            rs.close();
            ps.close();
            dbs.close();
        } catch (Exception e) {
            out.println("<h3 class='text-danger'>Exception: " + e.getMessage() + "</h3>");
            e.printStackTrace();  
        }
    }
%>

</body>
</html>

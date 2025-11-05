<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="conn.Conn" %>

<%
// Set content type
response.setContentType("text/html;charset=UTF-8");

// Get form data
String name = request.getParameter("name");
String email = request.getParameter("email");
String subject = request.getParameter("subject");
String message = request.getParameter("message");

// Validate required fields
if(name == null || name.trim().isEmpty()) {
    response.sendRedirect("Contact.jsp?status=error&message=Name is required");
    return;
}

if(email == null || email.trim().isEmpty()) {
    response.sendRedirect("Contact.jsp?status=error&message=Email is required");
    return;
}

// Validate email format
if(!email.matches("^[\\w-\\.]+@([\\w-]+\\.)+[\\w-]{2,4}$")) {
    response.sendRedirect("Contact.jsp?status=error&message=Please enter a valid email address");
    return;
}

// Set defaults for optional fields
if(subject == null) subject = "";
if(message == null) message = "";

// Database operation
Connection conn = null;
PreparedStatement pstmt = null;
int result = 0;

try {
    // Get database connection
    conn = Conn.getConn();
    
    // Prepare SQL statement
    String sql = "INSERT INTO contact_us (name, email, subject, message) VALUES (?, ?, ?, ?)";
    pstmt = conn.prepareStatement(sql);
    pstmt.setString(1, name.trim());
    pstmt.setString(2, email.trim());
    pstmt.setString(3, subject.trim());
    pstmt.setString(4, message.trim());
    
    // Execute query
    result = pstmt.executeUpdate();
    
} catch(SQLException e) {
    response.sendRedirect("Contact.jsp?status=error&message=Database error occurred");
    return;
} finally {
    // Close resources
    try {
        if(pstmt != null) pstmt.close();
    } catch(SQLException e) { /* Ignored */ }
    try {
        if(conn != null) conn.close();
    } catch(SQLException e) { /* Ignored */ }
}

// Redirect based on result
if(result > 0) {
    response.sendRedirect("Contact.jsp?status=success&message=Your message has been sent successfully!");
} else {
    response.sendRedirect("Contact.jsp?status=error&message=Failed to save your message");
}
%>
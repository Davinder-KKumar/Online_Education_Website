<%@ page import="java.sql.*" %>
<%@ page import="conn.Conn" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    int id = Integer.parseInt(request.getParameter("id"));

    try {
        Connection con = Conn.getConn();
        PreparedStatement pst = con.prepareStatement("DELETE FROM contactus WHERE id=?");
        pst.setInt(1, id);
        int rows = pst.executeUpdate();

        if (rows > 0) {
            response.sendRedirect("ViewContactQueries.jsp?msg=deleted");
        } else {
            out.println("<script>alert('Error: Query not deleted.'); window.location='ViewContactQueries.jsp';</script>");
        }
    } catch (Exception e) {
        out.println("<script>alert('Error: "+ e.getMessage() +"'); window.location='ViewContactQueries.jsp';</script>");
        e.printStackTrace();
    }
%>

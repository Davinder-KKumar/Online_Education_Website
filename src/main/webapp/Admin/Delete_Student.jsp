<%@ page import="java.sql.*" %>
<%@ page import="conn.Conn" %>
<%
    String id = request.getParameter("stu_id");

    try {
        Connection con = Conn.getConn();
        String query = "DELETE FROM admission WHERE stu_id = ?";
        PreparedStatement ps = con.prepareStatement(query);
        ps.setInt(1, Integer.parseInt(id));

        int rowsAffected = ps.executeUpdate();

        if (rowsAffected > 0) {
            response.sendRedirect("View_Student_Data.jsp");
        } else {
            out.println("<script>alert('Record not found or not deleted.'); location.href='View_Student_Data.jsp';</script>");
        }

        ps.close();
        con.close();
    } catch (Exception e) {
        out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
        e.printStackTrace();
    }
%>

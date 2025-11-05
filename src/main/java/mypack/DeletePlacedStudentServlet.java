package mypack;

import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.sql.*;
import conn.Conn;
import jakarta.servlet.annotation.WebServlet;

@WebServlet("/Admin/DeletePlacedStudentServlet")
public class DeletePlacedStudentServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        try (Connection con = Conn.getConn()) {
            PreparedStatement ps = con.prepareStatement("DELETE FROM placed_students WHERE id=?");
            ps.setInt(1, id);
            int i = ps.executeUpdate();
            response.sendRedirect("ViewPlacedStudents.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
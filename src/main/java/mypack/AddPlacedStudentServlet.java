package mypack;

import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@WebServlet("/Admin/AddPlacedStudentServlet")
@MultipartConfig(fileSizeThreshold = 1024*1024*2, // 2MB
                 maxFileSize = 1024*1024*10,      // 10MB
                 maxRequestSize = 1024*1024*50)   // 50MB
public class AddPlacedStudentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Change these according to your DB
    private String dbURL = "jdbc:mysql://localhost:3306/adj";
    private String dbUser = "root";
    private String dbPass = "Davinder27@";

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        try {
            String studentName = request.getParameter("studentName");
            String companyName = request.getParameter("companyName");
            String technology = request.getParameter("technology");
            String packageOffered = request.getParameter("packageOffered");

            // Handle File Upload
            Part filePart = request.getPart("studentImage");
            String fileName = filePart.getSubmittedFileName();

            String uploadPath = getServletContext().getRealPath("") + File.separator + "Images";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdir();

            filePart.write(uploadPath + File.separator + fileName);

            // Save to Database
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/adj", "root", "Davinder27@");

            String sql = "INSERT INTO placed_students (student_name, company, technology, package, image_filename) VALUES (?,?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, studentName);
            ps.setString(2, companyName);
            ps.setString(3, technology);
            ps.setString(4, packageOffered);
            ps.setString(5, fileName);

            int i = ps.executeUpdate();
            if (i > 0) {
                // ✅ Redirect to ViewPlacedStudents.jsp on success
                response.sendRedirect("ViewPlacedStudents.jsp");
            } else {
                response.getWriter().println("Failed to add student record.");
            }

            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace(out);
        }
    }
}

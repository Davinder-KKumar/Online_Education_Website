package mypack;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import conn.conn;

@WebServlet("/FileUploadServlet")  // Servlet URL mapping
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 2,  // 2MB
        maxFileSize = 1024 * 1024 * 10,       // 10MB
        maxRequestSize = 1024 * 1024 * 50     // 50MB
)
public class FileUploadServlet extends HttpServlet {

    private static final String UPLOAD_DIR = "Images";  // Folder inside webapp

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        // Get form fields
        String name = request.getParameter("name");
        String skill = request.getParameter("skill");
        String exp = request.getParameter("exp");

        // Get the uploaded file
        Part part = request.getPart("file");
        if (part == null || part.getSize() == 0) {
            response.getWriter().println("Error: No file uploaded.");
            return;
        }

        // Validate file type
        String contentType = part.getContentType();
        if (!contentType.startsWith("image/")) {
            response.getWriter().println("Error: Only image files are allowed.");
            return;
        }

        // Generate a unique file name
        String originalFileName = part.getSubmittedFileName();
        String fileExtension = originalFileName.substring(originalFileName.lastIndexOf("."));
        String newFileName = System.currentTimeMillis() + fileExtension;

        // Save file to 'Images' folder inside webapp
        String uploadPath = getServletContext().getRealPath("") + File.separator + UPLOAD_DIR;
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        // Write the file to the folder
        part.write(uploadPath + File.separator + newFileName);

        // Save trainer details to database
        try (Connection dbs = conn.getconn()) {
            String sql = "INSERT INTO trainer(name, skill, exp, filename) VALUES (?, ?, ?, ?)";
            PreparedStatement pst = dbs.prepareStatement(sql);
            pst.setString(1, name);
            pst.setString(2, skill);
            pst.setString(3, exp);
            pst.setString(4, newFileName);

            int rows = pst.executeUpdate();

            if (rows > 0) {
                // ✅ Redirect to trainer list page
                response.sendRedirect(request.getContextPath() + "/Admin/ViewTrainer.jsp");
            } else {
                response.getWriter().println("Error: Trainer not added to database.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error saving trainer: " + e.getMessage());
        }
    }
}

import java.io.IOException;
import java.io.InputStream;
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

@WebServlet("/SellProductServlet")
@MultipartConfig(maxFileSize = 16177215) // 16MB for image upload
public class SellProductServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // Adjust DB connection for Derby
    private String jdbcURL = "jdbc:derby://localhost:1527/DormDealz";
    private String jdbcUsername = "username";
    private String jdbcPassword = "password";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String title = request.getParameter("title");
        String price = request.getParameter("price");
        String description = request.getParameter("description");
        String category = request.getParameter("category");
        
        Part filePart = request.getPart("image");
        String fileType = filePart.getContentType();

        if (fileType == null || !fileType.startsWith("image")) {
            response.getWriter().println("Error: Only image files are allowed.");
            return;
        }

        // Read image bytes
        byte[] imageBytes = null;
        try (InputStream inputStream = filePart.getInputStream()) {
            imageBytes = inputStream.readAllBytes();
        }

        String sql = "INSERT INTO products (title, price, description, image, category) VALUES (?, ?, ?, ?, ?)";

        try (Connection conn = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, title);
            stmt.setString(2, price);
            stmt.setString(3, description);
            stmt.setBytes(4, imageBytes);
            stmt.setString(5, category);

            int row = stmt.executeUpdate();
            if (row > 0) {
                response.sendRedirect("productsList.jsp"); // redirect to product list
            } else {
                response.getWriter().println("Failed to add product.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}

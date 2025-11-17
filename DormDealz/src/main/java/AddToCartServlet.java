import java.io.IOException;
import java.sql.*;
import java.util.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/AddToCartServlet")
public class AddToCartServlet extends HttpServlet {

    private String jdbcURL = "jdbc:derby://localhost:1527/DormDealz";
    private String jdbcUsername = "username";
    private String jdbcPassword = "password";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int productId = Integer.parseInt(request.getParameter("id"));

        try (Connection conn = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
             PreparedStatement stmt = conn.prepareStatement("SELECT * FROM products WHERE id=?")) {

            stmt.setInt(1, productId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {   // ✅ move cursor first
                String title = rs.getString("title");
                String price = rs.getString("price");

                // ✅ only read image after rs.next()
                Blob imageBlob = rs.getBlob("image");
                String base64Image = "";
                if (imageBlob != null) {
                    byte[] imgBytes = imageBlob.getBytes(1, (int) imageBlob.length());
                    base64Image = java.util.Base64.getEncoder().encodeToString(imgBytes);
                }

                HttpSession session = request.getSession();
                List<Map<String, String>> cart = (List<Map<String, String>>) session.getAttribute("cart");
                if (cart == null) {
                    cart = new ArrayList<>();
                }

                Map<String, String> item = new HashMap<>();
                item.put("id", String.valueOf(productId));
                item.put("title", title);
                item.put("price", price);
                item.put("image", base64Image);   // ✅ store image in cart
                cart.add(item);

                session.setAttribute("cart", cart);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("cart.jsp");
    }
}

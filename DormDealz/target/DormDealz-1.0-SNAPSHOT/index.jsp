<%@ page import="java.sql.*" %>
<%@ page import="java.util.Base64" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>DormDealz | Student Marketplace</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://cdn.jsdelivr.net/npm/daisyui@latest/dist/full.css" rel="stylesheet" />
</head>
<body class="bg-base-200">

    <!-- Navbar -->
  
        <%@ include file="components/header.jsp" %>

    <!-- Hero Section -->
    <section class="hero min-h-[300px] bg-gradient-to-r from-blue-500 to-green-400 text-white">
        <div class="hero-content text-center">
            <div>
                <h1 class="text-5xl font-bold">Welcome to DormDealz</h1>
                <p class="py-4 text-lg">Buy & sell items with fellow students easily</p>
                <a href="sellProduct.jsp" class="btn btn-accent mt-4">Sell Your Item</a>
            </div>
        </div>
    </section>

    <!-- Featured Products -->
    <main class="max-w-6xl mx-auto px-6 py-10">
        <h2 class="text-3xl font-bold mb-6 text-center">Featured Products</h2>
        <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-8">
            <%
                String jdbcURL = "jdbc:derby://localhost:1527/DormDealz";
                String jdbcUsername = "username";
                String jdbcPassword = "password";

                try (Connection conn = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
                     Statement stmt = conn.createStatement();
                     ResultSet rs = stmt.executeQuery("SELECT * FROM products FETCH FIRST 3 ROWS ONLY")) {

                    while (rs.next()) {
                        String title = rs.getString("title");
                        String price = rs.getString("price");
                        String description = rs.getString("description");
                        String category = rs.getString("category");
                        Blob imageBlob = rs.getBlob("image");

                        String base64Image = "";
                        if (imageBlob != null) {
                            byte[] imgBytes = imageBlob.getBytes(1, (int) imageBlob.length());
                            base64Image = Base64.getEncoder().encodeToString(imgBytes);
                        }
            %>
            <!-- Product Card -->
            <div class="card bg-base-100 shadow-xl hover:shadow-2xl transition">
                <% if (!base64Image.isEmpty()) { %>
                    <figure><img src="data:image/jpeg;base64,<%= base64Image %>" alt="Product Image" class="h-48 w-full object-cover"/></figure>
                <% } else { %>
                    <figure><div class="h-48 w-full bg-base-300 flex items-center justify-center text-gray-500">No Image</div></figure>
                <% } %>
                <div class="card-body">
                    <h2 class="card-title"><%= title %> <span class="badge badge-secondary"><%= category %></span></h2>
                    <p class="text-green-600 font-bold">RM <%= price %></p>
                    <p class="text-sm text-gray-600"><%= description %></p>
                    <div class="card-actions justify-end mt-4">
                        <form action="AddToCartServlet" method="post">
                            <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
                            <button class="btn btn-primary w-full" type="submit">Add to Cart</button>
                        </form>
                    </div>
                </div>
            </div>
            <%
                    }
                } catch (Exception e) {
                    out.println("<p class='text-red-600'>Error: " + e.getMessage() + "</p>");
                }
            %>
        </div>
    </main>

    <!-- Footer -->
        <%@ include file="components/footer.jsp" %>

</body>
</html>

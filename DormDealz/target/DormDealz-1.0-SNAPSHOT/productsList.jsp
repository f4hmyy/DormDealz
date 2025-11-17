<%@ page import="java.sql.*" %>
<%@ page import="java.util.Base64" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>DormDealz | Products</title>
        <!-- Tailwind + DaisyUI -->
        <script src="https://cdn.tailwindcss.com"></script>
        <link href="https://cdn.jsdelivr.net/npm/daisyui@latest/dist/full.css" rel="stylesheet" />
    </head>
    <body class="bg-base-200">

        <%@ include file="components/header.jsp" %>


        <!-- Products Grid -->
        <main class="max-w-6xl mx-auto px-6 py-10">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-5 gap-8">
                <%
                    String jdbcURL = "jdbc:derby://localhost:1527/DormDealz";
                    String jdbcUsername = "username";
                    String jdbcPassword = "password";

                    try (Connection conn = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword); Statement stmt = conn.createStatement(); ResultSet rs = stmt.executeQuery("SELECT * FROM products")) {

                        while (rs.next()) {
                            String title = rs.getString("title");
                            String price = rs.getString("price");
                            String description = rs.getString("description");
                            Blob imageBlob = rs.getBlob("image");
//                            String category = rs.getcategory("category");

                            String base64Image = "";
                            if (imageBlob != null) {
                                byte[] imgBytes = imageBlob.getBytes(1, (int) imageBlob.length());
                                base64Image = Base64.getEncoder().encodeToString(imgBytes);
                            }
                %>
                <!-- DaisyUI Product Card -->
                <div class="card bg-base-100 shadow-xl hover:shadow-2xl transition">
                    <% if (!base64Image.isEmpty()) {%>
                    <figure><img src="data:image/jpeg;base64,<%= base64Image%>" alt="Product Image" class="h-48 w-full object-cover"/></figure>
                        <% } else { %>
                    <figure><div class="h-48 w-full bg-base-300 flex items-center justify-center text-gray-500">No Image</div></figure>
                        <% }%>
                    <div class="card-body">
                        <h2 class="card-title"><%= title%> <span class="badge badge-secondary">New</span></h2>
                        <p class="text-green-600 font-bold">RM <%= price%></p>
                        <p class="text-sm text-gray-600"><%= description%></p>
                        <div class="card-actions justify-end mt-4">
                            <form action="AddToCartServlet" method="post">
                                <input type="hidden" name="id" value="<%= rs.getInt("id")%>">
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

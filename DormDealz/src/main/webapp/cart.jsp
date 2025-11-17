<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Your Cart</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://cdn.jsdelivr.net/npm/daisyui@latest/dist/full.css" rel="stylesheet" />
</head>

<!-- Navbar -->
<%@ include file="components/header.jsp" %>

<body class="flex flex-col min-h-screen bg-base-200">

    <!-- Main content -->
    <main class="flex-grow max-w-5xl mx-auto p-6 w-full">
        <h1 class="text-3xl font-bold mb-6">🛒 Your Cart</h1>
        <%
            List<Map<String, String>> cart = (List<Map<String, String>>) session.getAttribute("cart");
            if (cart == null || cart.isEmpty()) {
        %>
            <div class="text-center bg-base-100 p-6 rounded-lg shadow">
                <p class="text-lg mb-4">Your cart is empty.</p>
                <a href="productsList.jsp" class="btn btn-primary">Browse Products</a>
            </div>
        <%
            } else {
                double total = 0.0;
        %>
            <div class="overflow-x-auto">
                <table class="table w-full border rounded-lg shadow">
                    <thead class="bg-base-300">
                        <tr>
                            <th>Image</th>
                            <th>Title</th>
                            <th>Price (RM)</th>
                            <th>Quantity</th>
                            <th>Subtotal (RM)</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        for (int i = 0; i < cart.size(); i++) {
                            Map<String, String> item = cart.get(i);
                            String img = item.get("image");
                            String title = item.get("title");
                            double price = Double.parseDouble(item.get("price"));
                            int qty = Integer.parseInt(item.getOrDefault("quantity", "1"));
                            double subtotal = price * qty;
                            total += subtotal;
                    %>
                        <tr class="hover:bg-base-200">
                            <td>
                                <% if (img != null && !img.isEmpty()) { %>
                                    <img src="data:image/jpeg;base64,<%= img %>" 
                                         alt="Product Image" 
                                         class="w-20 h-20 object-cover rounded" />
                                <% } else { %>
                                    <div class="w-20 h-20 bg-base-300 flex items-center justify-center text-gray-500">
                                        No Image
                                    </div>
                                <% } %>
                            </td>
                            <td><%= title %></td>
                            <td><%= price %></td>
                            <td><%= qty %></td>
                            <td><%= subtotal %></td>
                            <td>
                                <form action="removeFromCart" method="post">
                                    <input type="hidden" name="index" value="<%= i %>" />
                                    <button type="submit" class="btn btn-error btn-sm">Remove</button>
                                </form>
                            </td>
                        </tr>
                    <%
                        }
                    %>
                    </tbody>
                </table>
            </div>

            <!-- Cart Total -->
            <div class="mt-6 flex justify-between items-center bg-base-100 p-4 rounded-lg shadow">
                <h2 class="text-xl font-semibold">Total: RM <%= total %></h2>
                <a href="checkout.jsp" class="btn btn-success">Proceed to Checkout</a>
            </div>
        <%
            }
        %>
    </main>

    <!-- Sticky Footer -->
    <%@ include file="components/footer.jsp" %>

</body>
</html>

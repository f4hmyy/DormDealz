<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<footer class="bg-base-300 mt-10">
    <div class="max-w-6xl mx-auto px-6 py-8 grid grid-cols-1 md:grid-cols-3 gap-6 text-base-content">
        
        <!-- About -->
        <div>
            <h2 class="font-bold text-lg mb-3">About Us</h2>
            <p class="text-sm">
                Student Marketplace is a platform for UiTM students to buy, sell, and share resources securely.
            </p>
        </div>

        <!-- Quick Links -->
        <div>
            <h2 class="font-bold text-lg mb-3">Quick Links</h2>
            <ul class="space-y-2 text-sm">
                <li><a href="index.jsp" class="hover:underline">Home</a></li>
                <li><a href="productsList.jsp" class="hover:underline">Products</a></li>
                <li><a href="cart.jsp" class="hover:underline">Your Cart</a></li>
                <li><a href="contact.jsp" class="hover:underline">Contact</a></li>
            </ul>
        </div>

        <!-- Contact -->
        <div>
            <h2 class="font-bold text-lg mb-3">Contact</h2>
            <p class="text-sm">📧 support@studentmarketplace.com</p>
            <p class="text-sm">📍 UiTM Shah Alam, Selangor</p>
            <div class="flex space-x-4 mt-3">
                <a href="#" class="btn btn-circle btn-sm"><i class="fa fa-facebook"></i></a>
                <a href="#" class="btn btn-circle btn-sm"><i class="fa fa-twitter"></i></a>
                <a href="#" class="btn btn-circle btn-sm"><i class="fa fa-instagram"></i></a>
            </div>
        </div>
    </div>

    <!-- Bottom bar -->
    <div class="bg-base-200 text-center py-4 text-sm">
        © <%= java.time.Year.now() %> Student Marketplace. All rights reserved.
    </div>
</footer>

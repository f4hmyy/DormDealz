<%-- 
    Document   : sellProduct
    Created on : 16 Nov 2025, 6:03:53 pm
    Author     : amiru
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Sell a Product</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://cdn.jsdelivr.net/npm/daisyui@latest/dist/full.css" rel="stylesheet" />
</head>

<!-- Navbar -->
<%@ include file="components/header.jsp" %>

<body class="flex flex-col min-h-screen bg-base-200">

    <!-- Main content -->
    <main class="flex-grow max-w-3xl mx-auto p-6 w-full">
        <h1 class="text-3xl font-bold mb-6">📦 Sell a Product</h1>

        <div class="bg-base-100 p-6 rounded-lg shadow">
            <form action="SellProductServlet" method="post" enctype="multipart/form-data" class="space-y-4">

                <!-- Title -->
                <div>
                    <label class="block font-semibold mb-1">Product Title</label>
                    <input type="text" name="title" required 
                           class="input input-bordered w-full" placeholder="Enter product name" />
                </div>

                <!-- Description -->
                <div>
                    <label class="block font-semibold mb-1">Description</label>
                    <textarea name="description" rows="4" required 
                              class="textarea textarea-bordered w-full" 
                              placeholder="Describe your product"></textarea>
                </div>

                <!-- Price -->
                <div>
                    <label class="block font-semibold mb-1">Price (RM)</label>
                    <input type="number" name="price" step="0.01" min="0" required 
                           class="input input-bordered w-full" placeholder="e.g. 25.00" />
                </div>

                <!-- Image Upload -->
                <div>
                    <label class="block font-semibold mb-1">Upload Image</label>
                    <input type="file" name="image" accept="image/*" 
                           class="file-input file-input-bordered w-full" />
                </div>
                
                <!--                 Category -->
                <div>
                    <label class="block font-semibold mb-1">Category</label>
                    <select name="category" class="select select-bordered w-full" required>
                        <option disabled selected>Select a category</option>
                        <option>Books</option>
                        <option>Electronics</option>
                        <option>Clothing</option>
                        <option>Stationery</option>
                        <option>Others</option>
                    </select>
                </div>

                <!-- Submit -->
                <div class="flex justify-end">
                    <button type="submit" class="btn btn-primary">Submit Product</button>
                </div>
            </form>
        </div>
    </main>
    
    
<%@ include file="components/footer.jsp" %>

</body>
</html>
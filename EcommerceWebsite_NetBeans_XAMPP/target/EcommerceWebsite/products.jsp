<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" import="java.util.List,com.ecommerce.model.Product" %>
<!DOCTYPE html>
<html>
<head><title>Products - ShopZone</title><link rel="stylesheet" href="css/style.css"></head>
<body>
<%@ include file="navbar.jsp" %>
<div class="page">
    <h1>All Products</h1>
    <p class="muted">Choose from our latest collection.</p>
    <%
        List<Product> products = (List<Product>) request.getAttribute("products");
        String productError = (String) request.getAttribute("productError");
        if (productError != null) {
    %>
        <p class="error"><%= productError %></p>
    <% } else if (products == null || products.isEmpty()) { %>
        <p class="muted">No active products were found. The database query returned zero rows where active = 1.</p>
    <% } else { %>
        <div class="grid">
        <% for (Product p : products) { %>
            <div class="card">
                <div class="product-img"><img src="images/<%= p.getImage() %>" alt="<%= p.getName() %>"></div>
                <h2><%= p.getName() %></h2>
                <p><%= p.getDescription() %></p>
                <div class="price">₹<%= String.format("%.2f", p.getPrice()) %></div>
                <p class="stock">Stock: <%= p.getStock() %></p>
                <button onclick="addCart('<%= p.getName().replace("'", "\\'") %>', <%= p.getPrice() %>)">Add to Cart</button>
            </div>
        <% } %>
        </div>
    <% } %>
</div>
<script>
function addCart(name, price) {
    let cart = JSON.parse(localStorage.getItem('cart') || '[]');
    let item = cart.find(i => i.name === name);
    if (item) item.qty++;
    else cart.push({name: name, price: price, qty: 1});
    localStorage.setItem('cart', JSON.stringify(cart));
    alert(name + ' added to cart!');
}
</script>
</body>
</html>
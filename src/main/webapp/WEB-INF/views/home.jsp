<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.fashionstore.model.Product" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>FashionStore - Discover Your Style</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
<link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/home.css">
</head>
<body>

<jsp:include page="components/navbar.jsp" />

<!-- ========== HERO ========== -->
<div class="hero-section">
    <div class="hero-stars"></div>
    <div class="hero-orb3"></div>
    <div class="hero-content">
        <div class="hero-badge">&#10024; New Collection 2025</div>
        <h1>Discover Your<br><span class="gradient-text">Fashion Style</span></h1>
        <p>Premium collections for Women, Men, Kids,<br>Footwear &amp; Accessories — all in one destination.</p>
        <div class="hero-buttons">
            <a href="<%= request.getContextPath() %>/products" class="hero-btn-primary">Shop Collection</a>
            <a href="<%= request.getContextPath() %>/products?category=Women" class="hero-btn-secondary">Women's Wear</a>
        </div>
    </div>
</div>

<!-- Stats bar -->
<div class="stats-bar">
    <div class="stat-item"><span class="stat-number">10,000+</span><span class="stat-label">Products</span></div>
    <div class="stat-item"><span class="stat-number">500+</span><span class="stat-label">Brands</span></div>
    <div class="stat-item"><span class="stat-number">Free</span><span class="stat-label">Shipping</span></div>
    <div class="stat-item"><span class="stat-number">30-Day</span><span class="stat-label">Easy Return</span></div>
</div>

<div class="container">

    <!-- ========== CATEGORIES ========== -->
    <div class="section-title">
        <h2>Shop by Category</h2>
        <p>Browse our wide range of fashion categories</p>
    </div>

    <div class="categories-grid">
        <a href="<%= request.getContextPath() %>/products?category=Women" class="category-card">
            <span class="category-icon">&#128507;</span>
            <h3>Women's Wear</h3>
            <p>Sarees, Kurtis, Western</p>
        </a>
        <a href="<%= request.getContextPath() %>/products?category=Men" class="category-card">
            <span class="category-icon">&#128084;</span>
            <h3>Men's Wear</h3>
            <p>Shirts, Pants, T-Shirts</p>
        </a>
        <a href="<%= request.getContextPath() %>/products?category=Kids" class="category-card">
            <span class="category-icon">&#129497;</span>
            <h3>Kids Wear</h3>
            <p>Boys, Girls &amp; Infants</p>
        </a>
        <a href="<%= request.getContextPath() %>/products?category=Footwear" class="category-card">
            <span class="category-icon">&#128608;</span>
            <h3>Footwear</h3>
            <p>Men's, Women's &amp; Kids</p>
        </a>
        <a href="<%= request.getContextPath() %>/products?category=Accessories" class="category-card">
            <span class="category-icon">&#128092;</span>
            <h3>Accessories</h3>
            <p>Watches, Belts, Bags</p>
        </a>
    </div>

    <!-- ========== LATEST ARRIVALS ========== -->
    <div class="section-title">
        <h2>Latest Arrivals</h2>
        <p>Fresh picks — just landed in our store</p>
    </div>

    <div class="products-grid">
    <%
        List<Product> latestProducts = (List<Product>) request.getAttribute("latestProducts");
        if(latestProducts != null && !latestProducts.isEmpty()) {
            for(Product product : latestProducts) {
    %>
        <div class="product-card"
             onclick="window.location='<%= request.getContextPath() %>/product-details?id=<%= product.getProductId() %>'">
            <img src="<%= request.getContextPath() + "/" + product.getImageUrl() %>"
                 alt="<%= product.getProductName() %>"
                 onerror="this.src='https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=400&h=300&fit=crop'">
            <div class="product-info">
                <h3><%= product.getProductName() %></h3>
                <p><%= product.getBrand() %> &bull; <%= product.getCategory() %></p>
                <h4>&#8377; <%= product.getPrice() %></h4>
                <div class="product-badges">
                    <span class="badge badge-shipping">Free Shipping</span>
                    <span class="badge badge-return">30-Day Return</span>
                    <span class="badge badge-secure">Secure Pay</span>
                </div>
                <a href="<%= request.getContextPath() %>/product-details?id=<%= product.getProductId() %>">
                    <button class="primary-btn">View Details</button>
                </a>
            </div>
        </div>
    <%
            }
        } else {
    %>
        <div style="grid-column:1/-1;text-align:center;padding:80px 0;color:#aaa;">
            <div style="font-size:56px;margin-bottom:16px;">&#128722;</div>
            <h3 style="color:#888;">No Products Yet — Add some from your database!</h3>
        </div>
    <%  } %>
    </div>

</div>

<jsp:include page="components/footer.jsp" />
</body>
</html>

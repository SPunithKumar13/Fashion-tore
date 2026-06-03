<div class="navbar">

    <!-- Logo: Playfair font, gradient, NO underline -->
    <a href="<%= request.getContextPath() %>/home" class="logo">FashionStore</a>

    <!-- Search -->
    <div class="search-box">
        <form action="<%= request.getContextPath() %>/products" method="get">
            <input type="text" name="search" placeholder="Search shirts, sarees, shoes...">
            <button type="submit">Search</button>
        </form>
    </div>

    <!-- Nav Links -->
    <div class="nav-links">
        <a href="<%= request.getContextPath() %>/home">Home</a>
        <a href="<%= request.getContextPath() %>/products">Products</a>
        <a href="<%= request.getContextPath() %>/cart">Cart</a>
        <a href="<%= request.getContextPath() %>/orders">Orders</a>
        <a href="<%= request.getContextPath() %>/login">Login</a>
        <a href="<%= request.getContextPath() %>/register">Register</a>
    </div>
</div>

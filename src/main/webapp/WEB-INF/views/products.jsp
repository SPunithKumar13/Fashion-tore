<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.fashionstore.model.Product" %>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<meta name="viewport"
content="width=device-width, initial-scale=1.0">

<title>Products - FashionStore</title>

<link rel="stylesheet"
href="<%= request.getContextPath() %>/assets/css/style.css">

<link rel="stylesheet"
href="<%= request.getContextPath() %>/assets/css/products.css">

</head>

<body>

<jsp:include page="components/navbar.jsp"/>

<div class="container products-page">

<!-- FILTERS -->

<div class="filters-section">

<h2>Filters</h2>

<div class="filter-group">

<h3>Categories</h3>

<div class="category-tree">

<a href="<%= request.getContextPath() %>/products">
All Products
</a>

<a href="<%= request.getContextPath() %>/products?category=Women">
Women
</a>

<a href="<%= request.getContextPath() %>/products?category=Men">
Men
</a>

<a href="<%= request.getContextPath() %>/products?category=Kids">
Kids
</a>

<a href="<%= request.getContextPath() %>/products?category=Footwear">
Footwear
</a>

<a href="<%= request.getContextPath() %>/products?category=Accessories">
Accessories
</a>

</div>

</div>

<div class="filter-group">

<h3>Price Range</h3>

₹ <span id="minPrice">0</span>

-

₹ <span id="maxPrice">50000</span>

<br><br>

<input
type="range"
id="priceMin"
min="0"
max="50000"
value="0"
oninput="updatePrice()">

<input
type="range"
id="priceMax"
min="0"
max="50000"
value="50000"
oninput="updatePrice()">

<br><br>

<button
class="primary-btn"
onclick="applyPriceFilter()">

Apply Filter

</button>

</div>

</div>



<!-- PRODUCTS -->

<div class="products-content">

<form
action="<%= request.getContextPath() %>/products"
method="get"
class="search-form">

<%

String category =
request.getParameter(
"category"
);

if(category != null){

%>

<input
type="hidden"
name="category"
value="<%= category %>">

<%

}

%>

<input
type="text"
name="search"
placeholder="Search products..."

value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>">

<button
type="submit"
class="primary-btn">

Search

</button>

</form>

<%

List<Product> products =
(List<Product>)
request.getAttribute(
"products"
);

%>

<div class="products-grid">

<%

if(products != null &&
!products.isEmpty()){

for(Product product : products){

%>

<div
class="product-card"
data-price="<%= product.getPrice() %>">

<img

class="product-image"

src="<%= product.getImageUrl()!=null ? product.getImageUrl() : "" %>"

alt="<%= product.getProductName() %>"

loading="lazy"

onerror="this.onerror=null;
this.src='https://picsum.photos/400/300?random=<%= product.getProductId() %>';">


<div class="product-info">

<h3>

<%= product.getProductName() %>

</h3>

<p>

<%= product.getBrand() %>

|

<%= product.getCategory() %>

</p>

<h4>

₹ <%= product.getPrice() %>

</h4>

<a
href="<%= request.getContextPath() %>/product-details?id=<%= product.getProductId() %>"
class="primary-btn">

View Details

</a>

</div>

</div>

<%

}

}else{

%>

<h2>

No Products Found

</h2>

<%

}

%>

</div>

</div>

</div>

<jsp:include page="components/footer.jsp"/>

<script>

function updatePrice(){

document.getElementById(
"minPrice"
).innerText =

document.getElementById(
"priceMin"
).value;

document.getElementById(
"maxPrice"
).innerText =

document.getElementById(
"priceMax"
).value;

}

function applyPriceFilter(){

const min =
parseFloat(
document.getElementById(
"priceMin"
).value
);

const max =
parseFloat(
document.getElementById(
"priceMax"
).value
);

document.querySelectorAll(
".product-card"
).forEach(card=>{

const price =
parseFloat(
card.dataset.price
);

card.style.display =

(price >= min &&
price <= max)

? ""

: "none";

});

}

updatePrice();

</script>

</body>

</html>
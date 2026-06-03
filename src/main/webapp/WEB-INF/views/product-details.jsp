<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="com.fashionstore.model.Product" %>

<%

Product product =
(Product) request.getAttribute("product");

if(product == null){

response.sendRedirect(
request.getContextPath()
+ "/products"
);

return;

}

%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<meta name="viewport"
content="width=device-width, initial-scale=1.0">

<title>

<%= product.getProductName() %>

- FashionStore

</title>

<link rel="stylesheet"

href="<%= request.getContextPath() %>/assets/css/style.css">

<link rel="stylesheet"

href="<%= request.getContextPath() %>/assets/css/product-details.css">

<style>

.product-details-container{

display:flex;

gap:60px;

padding:40px;

align-items:flex-start;

flex-wrap:wrap;

}

.product-image-section{

flex:1;

min-width:350px;

}

.product-image{

width:100%;

max-width:500px;

height:auto;

border-radius:12px;

object-fit:cover;

display:block;

box-shadow:0 4px 15px rgba(0,0,0,0.1);

}

.product-info-section{

flex:1;

min-width:350px;

}

.product-price{

font-size:42px;

font-weight:bold;

color:#7c3aed;

margin:20px 0;

}

.product-description{

font-size:18px;

line-height:1.7;

margin-bottom:25px;

}

.select-box{

width:250px;

padding:12px;

margin-bottom:20px;

}

.qty-box{

width:100px;

padding:12px;

margin-bottom:20px;

}

</style>

</head>

<body>

<jsp:include page="components/navbar.jsp"/>

<div class="container">

<div class="product-details-container">

<!-- IMAGE SECTION -->

<div class="product-image-section">

<img

class="product-image"

src="<%= product.getImageUrl() %>"

alt="<%= product.getProductName() %>"

onerror="this.onerror=null;
this.src='https://picsum.photos/600/600?random=<%= product.getProductId() %>';">


</div>

<!-- PRODUCT DETAILS -->

<div class="product-info-section">

<h1>

<%= product.getProductName() %>

</h1>

<h2>

Brand:

<%= product.getBrand() %>

</h2>

<div class="product-price">

₹ <%= product.getPrice() %>

</div>

<p class="product-description">

<%= product.getDescription() %>

</p>

<form action="<%= request.getContextPath() %>/cart"
method="post">

<input
type="hidden"
name="action"
value="add">

<input
type="hidden"
name="productId"
value="<%= product.getProductId() %>">

<select
name="selectedSize"
required>

<%
String[] sizes =
product.getSizes().split(",");

for(String size : sizes){
%>

<option value="<%= size.trim() %>">

<%= size.trim() %>

</option>

<%
}
%>

</select>

<br><br>

<input
type="number"
name="quantity"
value="1"
min="1"
required>

<br><br>

<button
type="submit"
class="primary-btn">

Add To Cart

</button>

</form>

</div>

</div>

</div>

<jsp:include page="components/footer.jsp"/>

</body>

</html>
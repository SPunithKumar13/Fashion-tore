<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.fashionstore.model.Cart" %>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<meta name="viewport"
content="width=device-width, initial-scale=1.0">

<title>Cart - Fashion Store</title>

<link rel="stylesheet"
href="<%= request.getContextPath() %>/assets/css/style.css">

<link rel="stylesheet"
href="<%= request.getContextPath() %>/assets/css/cart.css">

</head>

<body>

<jsp:include page="components/navbar.jsp" />

<div class="container">

<h1>

Your Cart

</h1>

<%

List<Cart> cartItems =
(List<Cart>) request.getAttribute(
"cartItems"
);

Object cartTotal =
request.getAttribute(
"cartTotal"
);

if(
cartItems != null &&
!cartItems.isEmpty()
){

%>

<div class="cart-layout">

<div class="cart-table-wrapper">

<table class="cart-table">

<thead>

<tr>

<th>Product ID</th>

<th>Price</th>

<th>Size</th>

<th>Quantity</th>

<th>Update</th>

<th>Remove</th>

</tr>

</thead>

<tbody>

<%

for(Cart cart : cartItems){

%>

<tr>

<td>

<%= cart.getProductId() %>

</td>

<td>

₹

₹ <%= String.format("%.2f", cart.getPrice()) %>

</td>

<td>

<%= cart.getSelectedSize() %>

</td>

<td>

<form action="<%= request.getContextPath() %>/cart?action=update"
method="post">

<input type="hidden"
name="cartId"
value="<%= cart.getCartId() %>">

<input type="number"
name="quantity"
value="<%= cart.getQuantity() %>"
min="1">

</td>

<td>

<button type="submit"
class="primary-btn-sm">

Update

</button>

</form>

</td>

<td>

<a href="<%= request.getContextPath() %>/cart?action=remove&cartId=<%= cart.getCartId() %>"
class="btn-remove">

Remove

</a>

</td>

</tr>

<%

}

%>

</tbody>

</table>

</div>



<div class="cart-summary-card">

<h3>

Order Summary

</h3>

<div class="summary-row">

<span>

Items

</span>

<strong>

<%= cartItems.size() %>

</strong>

</div>

<div class="summary-row">

<span>

Shipping

</span>

<span>

FREE

</span>

</div>

<hr>

<div class="summary-total-row">

<h2>

Grand Total

</h2>

<h2>

₹

<%= cartTotal != null
? cartTotal
: "0"
%>

</h2>

</div>

<div class="cart-actions">

<a href="<%= request.getContextPath() %>/checkout"
class="btn-checkout">

Proceed To Checkout

</a>

<a href="<%= request.getContextPath() %>/cart?action=clear"
class="btn-clear">

Clear Cart

</a>

</div>

</div>

</div>

<%

}else{

%>

<div class="empty-cart">

<h2>

Your Cart Is Empty

</h2>

<p>

Add products to continue shopping.

</p>

<a href="<%= request.getContextPath() %>/products"
class="primary-btn">

Start Shopping

</a>

</div>

<%

}

%>

</div>

<jsp:include page="components/footer.jsp" />

</body>

</html>
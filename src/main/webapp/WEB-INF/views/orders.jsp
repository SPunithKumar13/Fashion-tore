<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="com.fashionstore.model.Order" %>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<meta name="viewport"
content="width=device-width, initial-scale=1.0">

<title>My Orders - FashionStore</title>

<link rel="stylesheet"
href="<%= request.getContextPath() %>/assets/css/style.css">

<link rel="stylesheet"
href="<%= request.getContextPath() %>/assets/css/orders.css">

</head>

<body>

<jsp:include page="components/navbar.jsp" />

<div class="container">

<h1 class="page-title">

My Orders

</h1>

<%

List<Order> orders =
(List<Order>) request.getAttribute(
"orders"
);

String orderSuccess =
request.getParameter(
"success"
);

%>

<%

if("true".equals(orderSuccess)){

%>

<div class="order-success-card">

<h2>

Order Placed Successfully!

</h2>

<p>

Thank you for shopping with us.

</p>

<a href="<%= request.getContextPath() %>/products"
class="primary-btn">

Continue Shopping

</a>

</div>

<%

}
else if(
orders != null &&
!orders.isEmpty()
){

%>

<table class="orders-table">

<thead>

<tr>

<th>Order ID</th>

<th>Date</th>

<th>Total Amount</th>

<th>Payment</th>

<th>Status</th>

</tr>

</thead>

<tbody>

<%

for(Order order : orders){

%>

<tr>

<td>

#<%= order.getOrderId() %>

</td>

<td>

<%

if(order.getOrderDate()!=null){

SimpleDateFormat sdf =
new SimpleDateFormat(
"dd MMM yyyy"
);

out.print(
sdf.format(
order.getOrderDate()
)
);

}else{

out.print("-");

}

%>

</td>

<td>

₹

<%= order.getTotalAmount()!=null
? order.getTotalAmount()
: "0.00"
%>

</td>

<td>

<%= order.getPaymentMethod()!=null
? order.getPaymentMethod()
: "-"
%>

</td>

<td>

<%= order.getOrderStatus()!=null
? order.getOrderStatus()
: "Placed"
%>

</td>

</tr>

<%

}

%>

</tbody>

</table>

<%

}else{

%>

<div class="empty-orders">

<h2>

No Orders Yet

</h2>

<p>

You have not placed any orders.

</p>

<a href="<%= request.getContextPath() %>/products"
class="primary-btn">

Continue Shopping

</a>

</div>

<%

}

%>

</div>

<jsp:include page="components/footer.jsp" />

</body>

</html>
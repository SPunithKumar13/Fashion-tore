<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.fashionstore.model.Cart" %>
<%@ page import="com.fashionstore.model.User" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Checkout - FashionStore</title>
<link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
<link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/checkout.css">
</head>
<body>

<jsp:include page="components/navbar.jsp" />

<div class="container">
    <h1 class="page-title">Checkout</h1>

    <%
        User user      = (User) session.getAttribute("loggedInUser");
        List<Cart> cartItems = (List<Cart>) request.getAttribute("cartItems");
    %>

    <div class="checkout-container">

        <!-- LEFT: DELIVERY DETAILS TABLE -->
        <div class="delivery-section">
            <h2>Delivery Details</h2>
            <table class="delivery-table">
                <tbody>
                    <tr>
                        <th>Name</th>
                        <td><%= user.getFullName() %></td>
                    </tr>
                    <tr>
                        <th>Address</th>
                        <td><%= user.getAddress() %></td>
                    </tr>
                    <tr>
                        <th>Phone</th>
                        <td><%= user.getPhone() %></td>
                    </tr>
                    <tr>
                        <th>Delivery</th>
                        <td><span class="badge-delivery">Free Express Delivery</span></td>
                    </tr>
                    <tr>
                        <th>Returns</th>
                        <td><span class="badge-return-dt">30-Day Easy Return</span></td>
                    </tr>
                    <tr>
                        <th>Security</th>
                        <td><span class="badge-secure-dt">100% Secure Checkout</span></td>
                    </tr>
                </tbody>
            </table>
        </div>

        <!-- RIGHT: ORDER SUMMARY + PAYMENT -->
        <div class="summary-section">
            <h2>Order Summary</h2>

            <%
                int itemCount = 0;
                if(cartItems != null && !cartItems.isEmpty()) {
                    itemCount = cartItems.size();
                    for(Cart cart : cartItems) {
            %>
                <div class="summary-item">
                    <table class="summary-item-table">
                        <tbody>
                            <tr><th>Product</th><td>#<%= cart.getProductId() %></td></tr>
                            <tr><th>Size</th><td><%= cart.getSelectedSize() %></td></tr>
                            <tr><th>Qty</th><td><%= cart.getQuantity() %></td></tr>
                        </tbody>
                    </table>
                </div>
            <%  } } %>

            <!-- Grand Total — separate box, no overlap -->
            <div class="grand-total-box">
                <div class="grand-total-row">
                    <span>Items in cart</span>
                    <span><strong><%= itemCount %></strong></span>
                </div>
                <div class="grand-total-row">
                    <span>Shipping</span>
                    <span class="free-tag">FREE</span>
                </div>
                <div class="grand-total-row total-row">
                    <span>Grand Total</span>
                    <span class="total-amount"> ₹ <%= request.getAttribute("grandTotal") %></span>
                </div>
            </div>

            <!-- Payment Form -->
            <form action="<%= request.getContextPath() %>/place-order" method="post">
                <div class="payment-section">
                    <h3>Payment Method</h3>
                    <div class="payment-options">
                        <label class="payment-option">
                            <input type="radio" name="paymentMethod" value="Cash On Delivery" checked>
                            <span>Cash on Delivery</span>
                        </label>
                        <label class="payment-option">
                            <input type="radio" name="paymentMethod" value="UPI">
                            <span>UPI</span>
                        </label>
                        <label class="payment-option">
                            <input type="radio" name="paymentMethod" value="Card">
                            <span>Credit / Debit Card</span>
                        </label>
                    </div>
                </div>
                <button type="submit" class="place-order-btn">Place Order</button>
            </form>
        </div>

    </div>
</div>

<jsp:include page="components/footer.jsp" />
</body>
</html>

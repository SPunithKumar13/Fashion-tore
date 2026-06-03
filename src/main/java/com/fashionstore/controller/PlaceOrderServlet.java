package com.fashionstore.controller;

import java.io.IOException;

import com.fashionstore.dao.CartDAO;
import com.fashionstore.dao.OrderDAO;
import com.fashionstore.dao.impl.CartDAOImpl;
import com.fashionstore.dao.impl.OrderDAOImpl;
import com.fashionstore.model.Order;
import com.fashionstore.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/place-order")
public class PlaceOrderServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private CartDAO cartDAO;

    private OrderDAO orderDAO;



    @Override
    public void init() throws ServletException {

        cartDAO = new CartDAOImpl();

        orderDAO = new OrderDAOImpl();
    }



    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // Session Check

        HttpSession session =
                request.getSession(false);

        if(session == null ||
           session.getAttribute("loggedInUser") == null) {

            response.sendRedirect(
                    request.getContextPath() + "/login"
            );

            return;
        }



        // Logged In User

        User user =
                (User) session.getAttribute("loggedInUser");



        // Create Order Object

        Order order = new Order();

        order.setUserId(user.getUserId());

        order.setTotalAmount(
                java.math.BigDecimal.ZERO
        );

        order.setPaymentMethod(
                request.getParameter(
                        "paymentMethod"
                )
        );

        order.setOrderStatus(
                "Placed"
        );

        // Place Order

        orderDAO.placeOrder(order);



        // Clear Cart

        cartDAO.clearCart(user.getUserId());



        // Redirect To Orders Page with success flag

        response.sendRedirect(
                request.getContextPath() + "/orders?success=true"
        );
    }
}
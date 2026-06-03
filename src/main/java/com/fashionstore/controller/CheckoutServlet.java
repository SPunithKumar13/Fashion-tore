package com.fashionstore.controller;

import java.io.IOException;
import java.util.List;

import com.fashionstore.dao.CartDAO;
import com.fashionstore.dao.impl.CartDAOImpl;
import com.fashionstore.model.Cart;
import com.fashionstore.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private CartDAO cartDAO;

    @Override
    public void init() throws ServletException {

        cartDAO = new CartDAOImpl();
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)

            throws ServletException, IOException {

        HttpSession session =
                request.getSession(false);

        if(session == null ||
           session.getAttribute("loggedInUser") == null){

            response.sendRedirect(
                    request.getContextPath()
                    + "/login"
            );

            return;
        }

        User user =
                (User) session.getAttribute(
                        "loggedInUser"
                );

        int userId =
                user.getUserId();

        // FETCH CART ITEMS

        List<Cart> cartItems =
                cartDAO.getCartItemsByUser(
                        userId
                );

        // CALCULATE GRAND TOTAL

        double grandTotal = 0;

        for(Cart cart : cartItems){

            grandTotal +=
                    cart.getPrice()
                    *
                    cart.getQuantity();
        }

        System.out.println(
                "Grand Total = "
                + grandTotal
        );

        // SEND DATA TO JSP

        request.setAttribute(
                "cartItems",
                cartItems
        );

        request.setAttribute(
                "grandTotal",
                grandTotal
        );

        request.setAttribute(
                "user",
                user
        );

        request.getRequestDispatcher(
                "/WEB-INF/views/checkout.jsp"
        ).forward(
                request,
                response
        );
    }
}
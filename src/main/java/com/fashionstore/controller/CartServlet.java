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

@WebServlet("/cart")

public class CartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private CartDAO cartDAO;

    @Override
    public void init()
    throws ServletException {

        cartDAO =
                new CartDAOImpl();
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)

            throws ServletException,
                   IOException {

        HttpSession session =
                request.getSession(false);

        if(session == null ||
           session.getAttribute(
                   "loggedInUser") == null){

            response.sendRedirect(
                    request.getContextPath()
                    + "/login");

            return;
        }

        User user =
                (User) session.getAttribute(
                        "loggedInUser");

        int userId =
                user.getUserId();

        System.out.println(
                "Logged User ID = "
                + userId);

        String action =
                request.getParameter(
                        "action");

        // REMOVE ITEM

        if("remove".equals(action)){

            int cartId =
                    Integer.parseInt(
                            request.getParameter(
                                    "cartId"));

            cartDAO.removeCartItem(
                    cartId);

            response.sendRedirect(
                    request.getContextPath()
                    + "/cart");

            return;
        }

        // CLEAR CART

        if("clear".equals(action)){

            cartDAO.clearCart(
                    userId);

            response.sendRedirect(
                    request.getContextPath()
                    + "/cart");

            return;
        }

        // FETCH CART ITEMS

        List<Cart> cartItems =
                cartDAO.getCartItemsByUser(
                        userId);

        System.out.println(
                "Cart Count = "
                + cartItems.size());

        double total = 0;

        for(Cart cart : cartItems){

            total +=
                    cart.getPrice()
                    *
                    cart.getQuantity();

            System.out.println(
                    "Cart Product = "
                    + cart.getProductName()
            );
        }

        request.setAttribute(
                "cartItems",
                cartItems);

        request.setAttribute(
                "cartTotal",
                total);

        request.getRequestDispatcher(
                "/WEB-INF/views/cart.jsp")

                .forward(
                        request,
                        response);
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)

            throws ServletException,
                   IOException {

        HttpSession session =
                request.getSession(false);

        if(session == null ||
           session.getAttribute(
                   "loggedInUser") == null){

            response.sendRedirect(
                    request.getContextPath()
                    + "/login");

            return;
        }

        User user =
                (User) session.getAttribute(
                        "loggedInUser");

        int userId =
                user.getUserId();

        String action =
                request.getParameter(
                        "action");

        // ADD TO CART

        if("add".equals(action)){

            int productId =
                    Integer.parseInt(
                            request.getParameter(
                                    "productId"));

            String selectedSize =
                    request.getParameter(
                            "selectedSize");

            int quantity =
                    Integer.parseInt(
                            request.getParameter(
                                    "quantity"));

            Cart cart =
                    new Cart();

            cart.setUserId(
                    userId);

            cart.setProductId(
                    productId);

            cart.setSelectedSize(
                    selectedSize);

            cart.setQuantity(
                    quantity);

            boolean inserted =
                    cartDAO.addToCart(
                            cart);

            System.out.println(
                    "Inserted = "
                    + inserted);
        }

        // UPDATE CART

        if("update".equals(action)){

            int cartId =
                    Integer.parseInt(
                            request.getParameter(
                                    "cartId"));

            int quantity =
                    Integer.parseInt(
                            request.getParameter(
                                    "quantity"));

            cartDAO.updateCartQuantity(
                    cartId,
                    quantity);
        }

        response.sendRedirect(
                request.getContextPath()
                + "/cart");
    }
}
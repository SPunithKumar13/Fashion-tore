package com.fashionstore.controller;

import java.io.IOException;

import com.fashionstore.dao.ProductDAO;
import com.fashionstore.dao.impl.ProductDAOImpl;
import com.fashionstore.model.Product;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/product-details")

public class ProductDetailsServlet
extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ProductDAO productDAO;

    @Override
    public void init()
    throws ServletException {

        productDAO =
                new ProductDAOImpl();

    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)

            throws ServletException,
                   IOException {

        try {

            String idParam =
                    request.getParameter(
                            "id"
                    );

            if(idParam == null ||
               idParam.trim().isEmpty()) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/products"
                );

                return;
            }

            int productId =
                    Integer.parseInt(
                            idParam
                    );

            Product product =
                    productDAO.getProductById(
                            productId
                    );

            if(product == null) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/products"
                );

                return;
            }

            System.out.println(
                    "Product Loaded: "
                    + product.getProductName()
            );

            System.out.println(
                    "Image URL: "
                    + product.getImageUrl()
            );

            request.setAttribute(
                    "product",
                    product
            );

            request.getRequestDispatcher(
                    "/WEB-INF/views/product-details.jsp"
            ).forward(
                    request,
                    response
            );

        }

        catch(Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    request.getContextPath()
                    + "/products"
            );

        }

    }

}
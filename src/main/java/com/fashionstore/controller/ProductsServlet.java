package com.fashionstore.controller;

import java.io.IOException;
import java.util.List;

import com.fashionstore.dao.ProductDAO;
import com.fashionstore.dao.impl.ProductDAOImpl;
import com.fashionstore.model.Product;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/products")

public class ProductsServlet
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

        String category =
                request.getParameter(
                        "category"
                );

        String search =
                request.getParameter(
                        "search"
                );

        List<Product> products;

        try {

            if(category != null &&
               !category.trim().isEmpty()) {

                category =
                        category.trim();

                System.out.println(
                        "Filtering category = "
                        + category
                );

                products =
                        productDAO.getProductsByCategory(
                                category
                        );

            }

            else if(search != null &&
                    !search.trim().isEmpty()) {

                products =
                        productDAO.searchProducts(
                                search.trim()
                        );

            }

            else {

                products =
                        productDAO.getAllProducts();

            }

            System.out.println(
                    "Products count = "
                    + products.size()
            );

            request.setAttribute(
                    "products",
                    products
            );

            request.getRequestDispatcher(
                    "/WEB-INF/views/products.jsp"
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
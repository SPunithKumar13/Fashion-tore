package com.fashionstore.utility;

import java.util.List;

import com.fashionstore.dao.ProductDAO;
import com.fashionstore.dao.impl.ProductDAOImpl;
import com.fashionstore.model.Product;

public class ProductDAOTest {

    public static void main(String[] args) {

        // Create DAO Object
        ProductDAO productDAO = new ProductDAOImpl();

        // Fetch All Products
        List<Product> products = productDAO.getAllProducts();

        // Check if products exist
        if (products.isEmpty()) {

            System.out.println("No Products Found");

        } else {

            // Loop through products
            for (Product product : products) {

                System.out.println("======================================");

                System.out.println("Product ID      : " + product.getProductId());
                System.out.println("Product Name    : " + product.getProductName());
                System.out.println("Description     : " + product.getDescription());
                System.out.println("Category        : " + product.getCategory());
                System.out.println("Brand           : " + product.getBrand());
                System.out.println("Price           : " + product.getPrice());
                System.out.println("Stock Quantity  : " + product.getStockQuantity());
                System.out.println("Sizes           : " + product.getSizes());
                System.out.println("Image URL       : " + product.getImageUrl());
                System.out.println("Created At      : " + product.getCreatedAt());

                System.out.println("======================================");
                System.out.println();
            }
        }
    }
}
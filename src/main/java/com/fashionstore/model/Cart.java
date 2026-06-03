package com.fashionstore.model;

import java.sql.Timestamp;

public class Cart {

    private int cartId;

    private int userId;

    private int productId;

    private String selectedSize;

    private int quantity;

    private Timestamp addedAt;

    // Product Details

    private String productName;

    private double price;

    private String imageUrl;

    // Default Constructor

    public Cart() {

    }

    // Getters and Setters

    public int getCartId() {

        return cartId;
    }

    public void setCartId(
            int cartId) {

        this.cartId =
                cartId;
    }

    public int getUserId() {

        return userId;
    }

    public void setUserId(
            int userId) {

        this.userId =
                userId;
    }

    public int getProductId() {

        return productId;
    }

    public void setProductId(
            int productId) {

        this.productId =
                productId;
    }

    public String getSelectedSize() {

        return selectedSize;
    }

    public void setSelectedSize(
            String selectedSize) {

        this.selectedSize =
                selectedSize;
    }

    public int getQuantity() {

        return quantity;
    }

    public void setQuantity(
            int quantity) {

        this.quantity =
                quantity;
    }

    public Timestamp getAddedAt() {

        return addedAt;
    }

    public void setAddedAt(
            Timestamp addedAt) {

        this.addedAt =
                addedAt;
    }

    public String getProductName() {

        return productName;
    }

    public void setProductName(
            String productName) {

        this.productName =
                productName;
    }

    public double getPrice() {

        return price;
    }

    public void setPrice(
            double price) {

        this.price =
                price;
    }

    public String getImageUrl() {

        return imageUrl;
    }

    public void setImageUrl(
            String imageUrl) {

        this.imageUrl =
                imageUrl;
    }
}
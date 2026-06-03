package com.fashionstore.dao;

import java.util.List;

import com.fashionstore.model.Cart;

public interface CartDAO {

    boolean addToCart(Cart cart);

    List<Cart> getCartItemsByUser(int userId);

    boolean updateCartQuantity(int cartId, int quantity);

    boolean removeCartItem(int cartId);

    boolean clearCart(int userId);

    int getCartItemCount(int userId);
}
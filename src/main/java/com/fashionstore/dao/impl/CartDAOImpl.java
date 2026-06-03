package com.fashionstore.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import java.util.ArrayList;
import java.util.List;

import com.fashionstore.dao.CartDAO;
import com.fashionstore.model.Cart;
import com.fashionstore.utility.DBConnection;

public class CartDAOImpl implements CartDAO {

    private Connection connection;

    public CartDAOImpl() {

        connection =
                DBConnection.getConnection();
    }

    @Override
    public boolean addToCart(Cart cart) {

        String query =

        "INSERT INTO cart " +

        "(user_id, product_id, selected_size, quantity) " +

        "VALUES (?, ?, ?, ?)";

        try {

            PreparedStatement ps =
                    connection.prepareStatement(
                            query
                    );

            ps.setInt(
                    1,
                    cart.getUserId()
            );

            ps.setInt(
                    2,
                    cart.getProductId()
            );

            ps.setString(
                    3,
                    cart.getSelectedSize()
            );

            ps.setInt(
                    4,
                    cart.getQuantity()
            );

            return ps.executeUpdate() > 0;

        }

        catch(SQLException e){

            e.printStackTrace();
        }

        return false;
    }

    @Override
    public List<Cart> getCartItemsByUser(
            int userId) {

        List<Cart> cartItems =
                new ArrayList<>();

        String query =

        "SELECT " +

        "c.cart_id, " +

        "c.user_id, " +

        "c.product_id, " +

        "c.selected_size, " +

        "c.quantity, " +

        "p.product_name, " +

        "p.price, " +

        "p.image_url " +

        "FROM cart c " +

        "INNER JOIN products p " +

        "ON c.product_id = p.product_id " +

        "WHERE c.user_id = ?";

        try {

            PreparedStatement ps =
                    connection.prepareStatement(
                            query
                    );

            ps.setInt(
                    1,
                    userId
            );

            ResultSet rs =
                    ps.executeQuery();

            while(rs.next()) {

                Cart cart =
                        new Cart();

                cart.setCartId(
                        rs.getInt(
                                "cart_id"
                        )
                );

                cart.setUserId(
                        rs.getInt(
                                "user_id"
                        )
                );

                cart.setProductId(
                        rs.getInt(
                                "product_id"
                        )
                );

                cart.setSelectedSize(
                        rs.getString(
                                "selected_size"
                        )
                );

                cart.setQuantity(
                        rs.getInt(
                                "quantity"
                        )
                );

                cart.setProductName(
                        rs.getString(
                                "product_name"
                        )
                );

                cart.setPrice(
                        rs.getDouble(
                                "price"
                        )
                );

                cart.setImageUrl(
                        rs.getString(
                                "image_url"
                        )
                );

                cartItems.add(
                        cart
                );
            }

            System.out.println(
                    "Retrieved Cart Size = "
                    + cartItems.size()
            );

        }

        catch(SQLException e){

            e.printStackTrace();
        }

        return cartItems;
    }

    @Override
    public boolean updateCartQuantity(
            int cartId,
            int quantity) {

        String query =

        "UPDATE cart " +

        "SET quantity=? " +

        "WHERE cart_id=?";

        try {

            PreparedStatement ps =
                    connection.prepareStatement(
                            query
                    );

            ps.setInt(
                    1,
                    quantity
            );

            ps.setInt(
                    2,
                    cartId
            );

            return ps.executeUpdate() > 0;

        }

        catch(SQLException e){

            e.printStackTrace();
        }

        return false;
    }

    @Override
    public boolean removeCartItem(
            int cartId) {

        String query =

        "DELETE FROM cart " +

        "WHERE cart_id=?";

        try {

            PreparedStatement ps =
                    connection.prepareStatement(
                            query
                    );

            ps.setInt(
                    1,
                    cartId
            );

            return ps.executeUpdate() > 0;

        }

        catch(SQLException e){

            e.printStackTrace();
        }

        return false;
    }

    @Override
    public boolean clearCart(
            int userId) {

        String query =

        "DELETE FROM cart " +

        "WHERE user_id=?";

        try {

            PreparedStatement ps =
                    connection.prepareStatement(
                            query
                    );

            ps.setInt(
                    1,
                    userId
            );

            return ps.executeUpdate() > 0;

        }

        catch(SQLException e){

            e.printStackTrace();
        }

        return false;
    }

    @Override
    public int getCartItemCount(
            int userId) {

        String query =

        "SELECT COUNT(*) " +

        "FROM cart " +

        "WHERE user_id=?";

        try {

            PreparedStatement ps =
                    connection.prepareStatement(
                            query
                    );

            ps.setInt(
                    1,
                    userId
            );

            ResultSet rs =
                    ps.executeQuery();

            if(rs.next()) {

                return rs.getInt(
                        1
                );
            }

        }

        catch(SQLException e){

            e.printStackTrace();
        }

        return 0;
    }
}
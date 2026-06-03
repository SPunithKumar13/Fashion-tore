package com.fashionstore.dao.impl;

import java.sql.*;
import java.util.*;

import com.fashionstore.dao.ProductDAO;
import com.fashionstore.model.Product;
import com.fashionstore.utility.DBConnection;

public class ProductDAOImpl implements ProductDAO {

    private Connection connection;

    public ProductDAOImpl() {

        connection = DBConnection.getConnection();

    }

    private Product mapRow(ResultSet rs)
            throws SQLException {

        Product p = new Product();

        p.setProductId(
                rs.getInt("product_id")
        );

        p.setProductName(
                rs.getString("product_name")
        );

        p.setDescription(
                rs.getString("description")
        );

        p.setCategory(
                rs.getString("category")
        );

        p.setBrand(
                rs.getString("brand")
        );

        p.setPrice(
                rs.getBigDecimal("price")
        );

        p.setStockQuantity(
                rs.getInt("stock_quantity")
        );

        p.setSizes(
                rs.getString("sizes")
        );

        p.setImageUrl(
                rs.getString("image_url")
        );

        p.setCreatedAt(
                rs.getTimestamp("created_at")
        );

        return p;
    }

    @Override
    public List<Product> getAllProducts() {

        List<Product> list =
                new ArrayList<>();

        try {

            String sql =
                    "SELECT * FROM products";

            PreparedStatement ps =
                    connection.prepareStatement(sql);

            ResultSet rs =
                    ps.executeQuery();

            while(rs.next()) {

                list.add(
                        mapRow(rs)
                );

            }

        } catch(Exception e) {

            e.printStackTrace();

        }

        return list;
    }

    @Override
    public Product getProductById(
            int productId) {

        try {

            String sql =
                    "SELECT * FROM products WHERE product_id=?";

            PreparedStatement ps =
                    connection.prepareStatement(sql);

            ps.setInt(
                    1,
                    productId
            );

            ResultSet rs =
                    ps.executeQuery();

            if(rs.next()) {

                return mapRow(rs);

            }

        } catch(Exception e) {

            e.printStackTrace();

        }

        return null;
    }

    @Override
    public List<Product> getProductsByCategory(
            String category) {

        List<Product> list =
                new ArrayList<>();

        try {

            String sql =
                    "SELECT * FROM products " +
                    "WHERE LOWER(category)=LOWER(?)";

            PreparedStatement ps =
                    connection.prepareStatement(sql);

            ps.setString(
                    1,
                    category.trim()
            );

            ResultSet rs =
                    ps.executeQuery();

            while(rs.next()) {

                list.add(
                        mapRow(rs)
                );

            }

        } catch(Exception e) {

            e.printStackTrace();

        }

        return list;
    }

    @Override
    public List<Product> searchProducts(
            String keyword) {

        List<Product> list =
                new ArrayList<>();

        try {

            String sql =
                    "SELECT * FROM products " +
                    "WHERE product_name LIKE ? " +
                    "OR brand LIKE ? " +
                    "OR category LIKE ? " +
                    "OR description LIKE ?";

            PreparedStatement ps =
                    connection.prepareStatement(sql);

            String search =
                    "%" + keyword + "%";

            ps.setString(1, search);
            ps.setString(2, search);
            ps.setString(3, search);
            ps.setString(4, search);

            ResultSet rs =
                    ps.executeQuery();

            while(rs.next()) {

                list.add(
                        mapRow(rs)
                );

            }

        } catch(Exception e) {

            e.printStackTrace();

        }

        return list;
    }

    @Override
    public List<Product> filterProducts(
            String category,
            String search,
            String sort) {

        List<Product> list =
                new ArrayList<>();

        StringBuilder sql =
                new StringBuilder(
                        "SELECT * FROM products WHERE 1=1"
                );

        if(category != null &&
           !category.trim().isEmpty()) {

            sql.append(
                    " AND LOWER(category)=LOWER(?)"
            );

        }

        if(search != null &&
           !search.trim().isEmpty()) {

            sql.append(
             " AND (product_name LIKE ? " +
             "OR brand LIKE ? " +
             "OR description LIKE ?)"
            );

        }

        if("priceLowToHigh".equals(sort)) {

            sql.append(
                    " ORDER BY price ASC"
            );

        }

        if("priceHighToLow".equals(sort)) {

            sql.append(
                    " ORDER BY price DESC"
            );

        }

        try {

            PreparedStatement ps =
                    connection.prepareStatement(
                            sql.toString()
                    );

            int index = 1;

            if(category != null &&
               !category.trim().isEmpty()) {

                ps.setString(
                        index++,
                        category.trim()
                );

            }

            if(search != null &&
               !search.trim().isEmpty()) {

                String keyword =
                        "%" + search + "%";

                ps.setString(index++, keyword);
                ps.setString(index++, keyword);
                ps.setString(index++, keyword);

            }

            ResultSet rs =
                    ps.executeQuery();

            while(rs.next()) {

                list.add(
                        mapRow(rs)
                );

            }

        } catch(Exception e) {

            e.printStackTrace();

        }

        return list;
    }

    @Override
    public List<Product> getLatestProducts() {

        List<Product> list =
                new ArrayList<>();

        try {

            PreparedStatement ps =
                    connection.prepareStatement(
                            "SELECT * FROM products " +
                            "ORDER BY created_at DESC LIMIT 9"
                    );

            ResultSet rs =
                    ps.executeQuery();

            while(rs.next()) {

                list.add(
                        mapRow(rs)
                );

            }

        } catch(Exception e) {

            e.printStackTrace();

        }

        return list;
    }

    @Override
    public List<Product> getRelatedProducts(
            String category) {

        List<Product> list =
                new ArrayList<>();

        try {

            PreparedStatement ps =
                    connection.prepareStatement(
                            "SELECT * FROM products " +
                            "WHERE LOWER(category)=LOWER(?) " +
                            "LIMIT 4"
                    );

            ps.setString(
                    1,
                    category
            );

            ResultSet rs =
                    ps.executeQuery();

            while(rs.next()) {

                list.add(
                        mapRow(rs)
                );

            }

        } catch(Exception e) {

            e.printStackTrace();

        }

        return list;
    }
}
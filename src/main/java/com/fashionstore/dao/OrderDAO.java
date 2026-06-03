package com.fashionstore.dao;

import java.util.List;

import com.fashionstore.model.Order;
import com.fashionstore.model.OrderItem;

public interface OrderDAO {

    boolean placeOrder(Order order);

    boolean addOrderItem(OrderItem orderItem);

    List<Order> getOrdersByUser(int userId);

    List<OrderItem> getOrderItemsByOrder(int orderId);

    Order getOrderById(int orderId);
}
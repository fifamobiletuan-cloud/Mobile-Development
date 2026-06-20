package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;

import java.util.List;
import java.util.Map;


import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Order;

public interface OrderService {
    Order createOrder(Order order);
    Order createMobileOrder(Map<String, Object> payload);
    Order getOrderById(String orderId);
    List<Order> getAllOrders();
    Order updateOrder(Order order);
    void deleteOrder(String orderId);
    void deleteAllOrders();
    List<Order> getOrdersByEmail(String email);
}

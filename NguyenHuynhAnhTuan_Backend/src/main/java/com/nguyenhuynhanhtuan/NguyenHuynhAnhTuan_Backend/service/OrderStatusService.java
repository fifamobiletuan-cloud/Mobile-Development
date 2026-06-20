package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;

import java.util.List;


import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.OrderStatus;

public interface OrderStatusService {
    OrderStatus createOrderStatus(OrderStatus orderStatus);
    OrderStatus getOrderStatusById(Long orderStatusId);
    List<OrderStatus> getAllOrderStatuss();
    OrderStatus updateOrderStatus(OrderStatus orderStatus);
    void deleteOrderStatus(Long orderStatusId);
}


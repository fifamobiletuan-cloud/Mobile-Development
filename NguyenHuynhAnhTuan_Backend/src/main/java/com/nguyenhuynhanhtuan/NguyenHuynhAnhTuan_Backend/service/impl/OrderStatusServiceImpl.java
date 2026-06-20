package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.impl;

import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.OrderStatus;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.OrderStatusRepository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.OrderStatusService;

import java.util.List;


@Service
@AllArgsConstructor
public class OrderStatusServiceImpl implements OrderStatusService {

    private OrderStatusRepository orderStatusRepository;

    @Override
    public OrderStatus createOrderStatus(OrderStatus orderStatus) {
        return orderStatusRepository.save(orderStatus);
    }

    @Override
    public OrderStatus getOrderStatusById(Long orderStatusId) {
        return orderStatusRepository.findById(orderStatusId).orElse(null);
    }

    @Override
    public List<OrderStatus> getAllOrderStatuss() {
        return orderStatusRepository.findAll();
    }

    @Override
    public OrderStatus updateOrderStatus(OrderStatus orderStatus) {
        return orderStatusRepository.save(orderStatus);
    }

    @Override
    public void deleteOrderStatus(Long orderStatusId) {
        orderStatusRepository.deleteById(orderStatusId);
    }
}


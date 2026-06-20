package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Order;



import java.util.List;

public interface OrderRepository extends JpaRepository<Order, String> {
    List<Order> findByCustomerEmailOrderByCreatedAtDesc(String customerEmail);
}


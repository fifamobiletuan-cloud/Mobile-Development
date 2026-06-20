package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Customer;



public interface CustomerRepository extends JpaRepository<Customer, Long> {
}


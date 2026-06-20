package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Card;



public interface CardRepository extends JpaRepository<Card, Long> {
}


package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Notification;



public interface NotificationRepository extends JpaRepository<Notification, Long> {
}


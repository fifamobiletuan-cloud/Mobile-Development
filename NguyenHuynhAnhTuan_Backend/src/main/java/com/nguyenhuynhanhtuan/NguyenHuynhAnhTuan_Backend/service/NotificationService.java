package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;

import java.util.List;


import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Notification;

public interface NotificationService {
    Notification createNotification(Notification notification);
    Notification getNotificationById(Long notificationId);
    List<Notification> getAllNotifications();
    Notification updateNotification(Notification notification);
    void deleteNotification(Long notificationId);
}


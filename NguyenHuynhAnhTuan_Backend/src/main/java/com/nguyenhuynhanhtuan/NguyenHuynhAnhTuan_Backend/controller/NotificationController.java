package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.controller;

import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Notification;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.NotificationService;

import java.util.List;


@RestController
@AllArgsConstructor
@RequestMapping("api/notifications")
public class NotificationController {

    private NotificationService notificationService;

    @PostMapping
    public ResponseEntity<Notification> createNotification(@RequestBody Notification notification) {
        Notification savedNotification = notificationService.createNotification(notification);
        return new ResponseEntity<>(savedNotification, HttpStatus.CREATED);
    }

    @GetMapping("{id}")
    public ResponseEntity<Notification> getNotificationById(@PathVariable("id") Long notificationId) {
        Notification notification = notificationService.getNotificationById(notificationId);
        return new ResponseEntity<>(notification, HttpStatus.OK);
    }

    @GetMapping
    public ResponseEntity<List<Notification>> getAllNotifications() {
        List<Notification> notifications = notificationService.getAllNotifications();
        return new ResponseEntity<>(notifications, HttpStatus.OK);
    }

    @PutMapping("{id}")
    public ResponseEntity<Notification> updateNotification(@PathVariable("id") Long notificationId, @RequestBody Notification notification) {
        notification.setId(notificationId);
        Notification updatedNotification = notificationService.updateNotification(notification);
        return new ResponseEntity<>(updatedNotification, HttpStatus.OK);
    }

    @DeleteMapping("{id}")
    public ResponseEntity<String> deleteNotification(@PathVariable("id") Long notificationId) {
        notificationService.deleteNotification(notificationId);
        return new ResponseEntity<>("Notification successfully deleted!", HttpStatus.OK);
    }
}


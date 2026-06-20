package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity;


import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "orderstatuses")
public class OrderStatus {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name="status_name", columnDefinition = "TEXT")
    private String statusName;

    @Column(name="color", columnDefinition = "TEXT")
    private String color;

    @Column(name="privacy", columnDefinition = "TEXT")
    private String privacy;

    @org.hibernate.annotations.CreationTimestamp
    @Column(updatable = false)
    private java.util.Date createdAt;

    @org.hibernate.annotations.UpdateTimestamp
    private java.util.Date updatedAt;
}


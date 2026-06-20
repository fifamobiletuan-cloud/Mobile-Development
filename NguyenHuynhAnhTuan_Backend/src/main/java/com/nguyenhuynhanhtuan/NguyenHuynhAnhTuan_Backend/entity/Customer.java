package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity;


import java.util.Date;
import java.math.BigDecimal;
import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import com.fasterxml.jackson.annotation.JsonIgnore;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "customers")
public class Customer {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name="first_name", columnDefinition = "TEXT")
    private String firstName;

    @Column(name="last_name", columnDefinition = "TEXT")
    private String lastName;

    @Column(name="email", columnDefinition = "TEXT")
    private String email;

    @Column(name="password_hash", columnDefinition = "TEXT")
    private String passwordHash;

    @Column(name="active")
    private boolean active;

    @Column(name="registered_at")
    private Date registeredAt;

    @CreationTimestamp
    @Column(updatable = false)
    private Date createdAt;

    @UpdateTimestamp
    private Date updatedAt;
}

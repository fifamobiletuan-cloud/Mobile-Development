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
@Table(name = "customeraddresses")
public class CustomerAddress {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name="customer_id")
    @com.fasterxml.jackson.annotation.JsonIgnore
    private Customer customer;

    @Column(name="address_line1", columnDefinition = "TEXT")
    private String addressLine1;

    @Column(name="address_line2", columnDefinition = "TEXT")
    private String addressLine2;

    @Column(name="phone_number", columnDefinition = "TEXT")
    private String phoneNumber;

    @Column(name="dial_code", columnDefinition = "TEXT")
    private String dialCode;

    @Column(name="country", columnDefinition = "TEXT")
    private String country;

    @Column(name="postal_code", columnDefinition = "TEXT")
    private String postalCode;

    @Column(name="city", columnDefinition = "TEXT")
    private String city;

    @org.hibernate.annotations.CreationTimestamp
    @Column(updatable = false)
    private java.util.Date createdAt;

    @org.hibernate.annotations.UpdateTimestamp
    private java.util.Date updatedAt;
}


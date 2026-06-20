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
@Table(name = "suppliers")
public class Supplier {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name="supplier_name", columnDefinition = "TEXT")
    private String supplierName;

    @Column(name="company", columnDefinition = "TEXT")
    private String company;

    @Column(name="phone_number", columnDefinition = "TEXT")
    private String phoneNumber;

    @Column(name="address_line1", columnDefinition = "TEXT")
    private String addressLine1;

    @Column(name="address_line2", columnDefinition = "TEXT")
    private String addressLine2;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name="country_id")
    @JsonIgnore
    private Country country;

    @Column(name="city", columnDefinition = "TEXT")
    private String city;

    @Column(name="note", columnDefinition = "TEXT")
    private String note;

    @CreationTimestamp
    @Column(updatable = false)
    private Date createdAt;

    @UpdateTimestamp
    private Date updatedAt;
}

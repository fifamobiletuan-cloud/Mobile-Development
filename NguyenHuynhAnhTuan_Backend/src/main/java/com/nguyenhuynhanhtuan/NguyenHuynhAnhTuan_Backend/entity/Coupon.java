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
@Table(name = "coupons")
public class Coupon {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name="code", columnDefinition = "TEXT")
    private String code;

    @Column(name="discount_value")
    private BigDecimal discountValue;

    @Column(name="discount_type", columnDefinition = "TEXT")
    private String discountType;

    @Column(name="times_used")
    private Integer timesUsed;

    @Column(name="max_usage")
    private Integer maxUsage;

    @Column(name="order_amount_limit")
    private BigDecimal orderAmountLimit;

    @Column(name="coupon_start_date")
    private Date couponStartDate;

    @Column(name="coupon_end_date")
    private Date couponEndDate;

    @CreationTimestamp
    @Column(updatable = false)
    private Date createdAt;

    @UpdateTimestamp
    private Date updatedAt;
}

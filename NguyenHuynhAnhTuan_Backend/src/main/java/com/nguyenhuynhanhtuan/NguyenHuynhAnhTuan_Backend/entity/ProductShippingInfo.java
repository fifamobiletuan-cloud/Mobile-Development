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
@Table(name = "product_shipping_info")
public class ProductShippingInfo {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name="product_id")
    @JsonIgnore
    private Product product;

    @Column(name="weight")
    private BigDecimal weight;

    @Column(name="weight_unit", columnDefinition = "TEXT")
    private String weightUnit;

    @Column(name="volume")
    private BigDecimal volume;

    @Column(name="volume_unit", columnDefinition = "TEXT")
    private String volumeUnit;

    @Column(name="dimension_width")
    private BigDecimal dimensionWidth;

    @Column(name="dimension_height")
    private BigDecimal dimensionHeight;

    @Column(name="dimension_depth")
    private BigDecimal dimensionDepth;

    @Column(name="dimension_unit", columnDefinition = "TEXT")
    private String dimensionUnit;

    @CreationTimestamp
    @Column(updatable = false)
    private Date createdAt;

    @UpdateTimestamp
    private Date updatedAt;
}

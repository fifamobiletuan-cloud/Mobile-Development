package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity;

import java.util.UUID;
import java.util.Date;
import java.math.BigDecimal;
import java.math.RoundingMode;
import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonIgnore;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "products")
public class Product {
    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private UUID id;

    @Column(name = "slug", columnDefinition = "TEXT")
    private String slug;

    @JsonProperty("product_name")
    @Column(name = "product_name")
    private String productName;

    @Column(name = "sku")
    private String sku;

    @JsonProperty("sale_price")
    @Column(name = "sale_price")
    private BigDecimal salePrice;

    @JsonProperty("compare_price")
    @Column(name = "compare_price")
    private BigDecimal comparePrice;

    @Column(name = "buying_price")
    private BigDecimal buyingPrice;

    @Column(name = "quantity")
    private Integer quantity;

    @JsonProperty("short_description")
    @Column(name = "short_description")
    private String shortDescription;

    @Column(name = "product_description", columnDefinition = "TEXT")
    private String productDescription;

    @JsonProperty("product_type")
    @Column(name = "product_type")
    private String productType;

    @JsonProperty("image_url")
    @Column(name = "image_url", columnDefinition = "TEXT")
    private String imageUrl;

    @Column(name = "published")
    private boolean published;

    @Column(name = "disable_out_of_stock")
    private Boolean disableOutOfStock;

    @Column(name = "note", columnDefinition = "TEXT")
    private String note;

    @Column(name = "rating")
    private Double rating;

    @JsonProperty("review_count")
    @Column(name = "review_count")
    private Integer reviewCount;

    @CreationTimestamp
    @Column(name = "created_at", updatable = false)
    private Date createdAt;

    @UpdateTimestamp
    @Column(name = "updated_at")
    private Date updatedAt;


    @Transient
    @JsonProperty("is_new")
    private boolean isNew;

    @Transient
    @JsonProperty("is_sale")
    private boolean isSale;

    @Transient
    @JsonProperty("discount_pct")
    public int getDiscountPct() {
        if (comparePrice != null && comparePrice.compareTo(BigDecimal.ZERO) > 0 && salePrice != null) {
            BigDecimal diff = comparePrice.subtract(salePrice);
            BigDecimal pct = diff.divide(comparePrice, 4, RoundingMode.HALF_UP)
                                 .multiply(BigDecimal.valueOf(100))
                                 .setScale(0, RoundingMode.HALF_UP);
            return pct.intValue();
        }
        return 0;
    }
}

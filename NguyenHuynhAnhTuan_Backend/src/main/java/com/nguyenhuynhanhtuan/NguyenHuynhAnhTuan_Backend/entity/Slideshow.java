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
@Table(name = "slideshows")
public class Slideshow {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name="title", columnDefinition = "TEXT")
    private String title;

    @Column(name="destination_url", columnDefinition = "TEXT")
    private String destinationUrl;

    @Column(name="image", columnDefinition = "TEXT")
    private String image;

    @Column(name="placeholder", columnDefinition = "TEXT")
    private String placeholder;

    @Column(name="description", columnDefinition = "TEXT")
    private String description;

    @Column(name="btn_label", columnDefinition = "TEXT")
    private String btnLabel;

    @Column(name="display_order")
    private Integer displayOrder;

    @Column(name="published")
    private boolean published;

    @Column(name="clicks")
    private Integer clicks;

    @Column(name="styles", columnDefinition = "TEXT")
    private String styles;

    @CreationTimestamp
    @Column(updatable = false)
    private Date createdAt;

    @UpdateTimestamp
    private Date updatedAt;
}

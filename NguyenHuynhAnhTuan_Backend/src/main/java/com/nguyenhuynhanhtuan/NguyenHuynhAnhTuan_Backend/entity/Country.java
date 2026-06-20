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
@Table(name = "countries")
public class Country {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @Column(name="iso", columnDefinition = "TEXT")
    private String iso;

    @Column(name="name", columnDefinition = "TEXT")
    private String name;

    @Column(name="upper_name", columnDefinition = "TEXT")
    private String upperName;

    @Column(name="iso3", columnDefinition = "TEXT")
    private String iso3;

    @Column(name="num_code")
    private Integer numCode;

    @Column(name="phone_code")
    private Integer phoneCode;

    @CreationTimestamp
    @Column(updatable = false)
    private Date createdAt;

    @UpdateTimestamp
    private Date updatedAt;
}

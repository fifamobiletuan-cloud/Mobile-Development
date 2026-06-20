package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity;

import jakarta.persistence.*;
import lombok.*;
import java.util.Date;
import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonIgnore;

@Entity
@Table(name = "reviews")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class Review {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @JsonIgnore
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "product_id")
    private Product product;
    
    @JsonIgnore
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "person_id")
    private Person person;
    
    private Double rating;
    private String content;
    
    @Column(name = "helpful_count")
    private Integer helpfulCount;
    
    @Column(name = "with_photo")
    private Boolean withPhoto;
    
    @Column(name = "created_at")
    @Temporal(TemporalType.TIMESTAMP)
    private Date createdAt;
    
    @JsonIgnore
    @OneToMany(mappedBy = "review", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<ReviewImage> reviewImages;


    @JsonProperty("personName")
    public String getPersonName() {
        return person != null ? person.getName() : "Unknown";
    }

    @JsonProperty("personAvatar")
    public String getPersonAvatar() {
        return person != null && person.getAvatarUrl() != null ? person.getAvatarUrl() : "https://i.pravatar.cc/150";
    }

    @JsonProperty("images")
    public List<String> getImages() {
        if (reviewImages != null) {
            return reviewImages.stream()
                    .map(ReviewImage::getImageUrl)
                    .collect(Collectors.toList());
        }
        return null;
    }
}

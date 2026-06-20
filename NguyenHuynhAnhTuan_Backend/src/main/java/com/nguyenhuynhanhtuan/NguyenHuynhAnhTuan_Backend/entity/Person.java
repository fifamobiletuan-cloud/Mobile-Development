package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity;
import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "persons")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class Person {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    private String name;
    
    @Column(name = "avatar_url")
    private String avatarUrl;
}

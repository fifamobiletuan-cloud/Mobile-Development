package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface UserRepository extends JpaRepository<User, Long> {

    Optional<User> findByEmailAndProvider(String email, String provider);

    Optional<User> findByProviderId(String providerId);

    boolean existsByEmail(String email);

    boolean existsByEmailAndProvider(String email, String provider);
}


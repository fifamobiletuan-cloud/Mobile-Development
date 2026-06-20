package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Review;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;
import java.util.UUID;

public interface ReviewRepository extends JpaRepository<Review, Long> {
    List<Review> findByProductIdOrderByCreatedAtDesc(UUID productId);
    boolean existsByProductIdAndPersonId(UUID productId, Long personId);
}

package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.ReviewImage;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface ReviewImageRepository extends JpaRepository<ReviewImage, Long> {
    List<ReviewImage> findByReviewId(Long reviewId);
}

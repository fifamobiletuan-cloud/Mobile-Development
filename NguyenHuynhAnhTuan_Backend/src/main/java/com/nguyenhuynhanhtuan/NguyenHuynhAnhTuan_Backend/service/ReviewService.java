package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Review;
import java.util.List;
import java.util.UUID;
import java.util.Map;

public interface ReviewService {
    List<Review> getReviewsByProduct(UUID productId);
    Review addReview(UUID productId, Map<String, Object> request);
    void deleteReview(Long reviewId);
}

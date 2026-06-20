package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.impl;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Person;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Product;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Review;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.ReviewImage;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.PersonRepository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.ProductRepository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.ReviewImageRepository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.ReviewRepository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.ReviewService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;
import java.util.UUID;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class ReviewServiceImpl implements ReviewService {
    private final ReviewRepository reviewRepository;
    private final ProductRepository productRepository;
    private final PersonRepository personRepository;
    private final ReviewImageRepository reviewImageRepository;

    @Override
    public List<Review> getReviewsByProduct(UUID productId) {
        return reviewRepository.findByProductIdOrderByCreatedAtDesc(productId);
    }

    @Override
    public Review addReview(UUID productId, Map<String, Object> request) {
        Product product = productRepository.findById(productId).orElseThrow(() -> new RuntimeException("Product not found"));
        
        String personName = (String) request.get("personName");
        String personAvatar = (String) request.get("personAvatar");
        Double rating = request.get("rating") instanceof Number ? ((Number) request.get("rating")).doubleValue() : 0.0;
        String content = (String) request.get("content");
        List<String> images = (List<String>) request.get("images");

        Person person = null;
        if (personName != null && !personName.isEmpty()) {
            person = personRepository.findByName(personName).orElseGet(() -> {
                Person newPerson = new Person();
                newPerson.setName(personName);
                newPerson.setAvatarUrl(personAvatar);
                return personRepository.save(newPerson);
            });
        } else {
            person = personRepository.findById(1).orElse(null);
        }

        if (person != null && reviewRepository.existsByProductIdAndPersonId(productId, person.getId())) {
            throw new RuntimeException("Bạn đã bình luận cho sản phẩm này rồi! Bạn chỉ được phép bình luận 1 lần.");
        }

        Review review = new Review();
        review.setProduct(product);
        review.setPerson(person);
        review.setRating(rating);
        review.setContent(content);
        review.setHelpfulCount(0);
        review.setWithPhoto(images != null && !images.isEmpty());
        review.setCreatedAt(new java.util.Date());
        
        Review savedReview = reviewRepository.save(review);

        if (images != null) {
            for (String imgUrl : images) {
                ReviewImage reviewImage = new ReviewImage();
                reviewImage.setReview(savedReview);
                reviewImage.setImageUrl(imgUrl);
                reviewImageRepository.save(reviewImage);
            }
            savedReview.setReviewImages(reviewImageRepository.findByReviewId(savedReview.getId()));
        }

        List<Review> allReviews = reviewRepository.findByProductIdOrderByCreatedAtDesc(productId);
        int count = allReviews.size();
        double totalRating = allReviews.stream().mapToDouble(Review::getRating).sum();
        product.setReviewCount(count);
        product.setRating(Math.round((totalRating / count) * 10.0) / 10.0);
        productRepository.save(product);

        return savedReview;
    }

    @Override
    public void deleteReview(Long reviewId) {
        Review review = reviewRepository.findById(reviewId).orElseThrow(() -> new RuntimeException("Review not found"));
        Product product = review.getProduct();
        
        reviewRepository.delete(review);
        
        List<Review> allReviews = reviewRepository.findByProductIdOrderByCreatedAtDesc(product.getId());
        int count = allReviews.size();
        if (count > 0) {
            double totalRating = allReviews.stream().mapToDouble(Review::getRating).sum();
            product.setReviewCount(count);
            product.setRating(Math.round((totalRating / count) * 10.0) / 10.0);
        } else {
            product.setReviewCount(0);
            product.setRating(0.0);
        }
        productRepository.save(product);
    }
}

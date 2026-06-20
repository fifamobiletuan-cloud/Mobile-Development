package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.impl;

import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.ProductCoupon;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.ProductCouponRepository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.ProductCouponService;

import java.util.List;


@Service
@AllArgsConstructor
public class ProductCouponServiceImpl implements ProductCouponService {

    private ProductCouponRepository productCouponRepository;

    @Override
    public ProductCoupon createProductCoupon(ProductCoupon productCoupon) {
        return productCouponRepository.save(productCoupon);
    }

    @Override
    public ProductCoupon getProductCouponById(Long productCouponId) {
        return productCouponRepository.findById(productCouponId).orElse(null);
    }

    @Override
    public List<ProductCoupon> getAllProductCoupons() {
        return productCouponRepository.findAll();
    }

    @Override
    public ProductCoupon updateProductCoupon(ProductCoupon productCoupon) {
        return productCouponRepository.save(productCoupon);
    }

    @Override
    public void deleteProductCoupon(Long productCouponId) {
        productCouponRepository.deleteById(productCouponId);
    }
}


package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;

import java.util.List;


import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.ProductCoupon;

public interface ProductCouponService {
    ProductCoupon createProductCoupon(ProductCoupon productCoupon);
    ProductCoupon getProductCouponById(Long productCouponId);
    List<ProductCoupon> getAllProductCoupons();
    ProductCoupon updateProductCoupon(ProductCoupon productCoupon);
    void deleteProductCoupon(Long productCouponId);
}


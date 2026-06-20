package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;

import java.util.List;


import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Coupon;

public interface CouponService {
    Coupon createCoupon(Coupon coupon);
    Coupon getCouponById(Long couponId);
    List<Coupon> getAllCoupons();
    Coupon updateCoupon(Coupon coupon);
    void deleteCoupon(Long couponId);
}


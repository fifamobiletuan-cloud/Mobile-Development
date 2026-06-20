package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.impl;

import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Coupon;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.CouponRepository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.CouponService;

import java.util.List;


@Service
@AllArgsConstructor
public class CouponServiceImpl implements CouponService {

    private CouponRepository couponRepository;

    @Override
    public Coupon createCoupon(Coupon coupon) {
        return couponRepository.save(coupon);
    }

    @Override
    public Coupon getCouponById(Long couponId) {
        return couponRepository.findById(couponId).orElse(null);
    }

    @Override
    public List<Coupon> getAllCoupons() {
        return couponRepository.findAll();
    }

    @Override
    public Coupon updateCoupon(Coupon coupon) {
        return couponRepository.save(coupon);
    }

    @Override
    public void deleteCoupon(Long couponId) {
        couponRepository.deleteById(couponId);
    }
}


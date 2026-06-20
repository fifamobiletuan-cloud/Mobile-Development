package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.controller;

import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Coupon;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.CouponService;

import java.util.List;


@RestController
@AllArgsConstructor
@RequestMapping("api/coupons")
public class CouponController {

    private CouponService couponService;

    @PostMapping
    public ResponseEntity<Coupon> createCoupon(@RequestBody Coupon coupon) {
        Coupon savedCoupon = couponService.createCoupon(coupon);
        return new ResponseEntity<>(savedCoupon, HttpStatus.CREATED);
    }

    @GetMapping("{id}")
    public ResponseEntity<Coupon> getCouponById(@PathVariable("id") Long couponId) {
        Coupon coupon = couponService.getCouponById(couponId);
        return new ResponseEntity<>(coupon, HttpStatus.OK);
    }

    @GetMapping
    public ResponseEntity<List<Coupon>> getAllCoupons() {
        List<Coupon> coupons = couponService.getAllCoupons();
        return new ResponseEntity<>(coupons, HttpStatus.OK);
    }

    @PutMapping("{id}")
    public ResponseEntity<Coupon> updateCoupon(@PathVariable("id") Long couponId, @RequestBody Coupon coupon) {
        coupon.setId(couponId);
        Coupon updatedCoupon = couponService.updateCoupon(coupon);
        return new ResponseEntity<>(updatedCoupon, HttpStatus.OK);
    }

    @DeleteMapping("{id}")
    public ResponseEntity<String> deleteCoupon(@PathVariable("id") Long couponId) {
        couponService.deleteCoupon(couponId);
        return new ResponseEntity<>("Coupon successfully deleted!", HttpStatus.OK);
    }
}


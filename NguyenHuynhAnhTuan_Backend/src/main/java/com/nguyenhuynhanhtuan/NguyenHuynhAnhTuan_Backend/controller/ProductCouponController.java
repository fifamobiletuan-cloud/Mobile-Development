package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.controller;

import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.ProductCoupon;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.ProductCouponService;

import java.util.List;


@RestController
@AllArgsConstructor
@RequestMapping("api/productCoupons")
public class ProductCouponController {

    private ProductCouponService productCouponService;

    @PostMapping
    public ResponseEntity<ProductCoupon> createProductCoupon(@RequestBody ProductCoupon productCoupon) {
        ProductCoupon savedProductCoupon = productCouponService.createProductCoupon(productCoupon);
        return new ResponseEntity<>(savedProductCoupon, HttpStatus.CREATED);
    }

    @GetMapping("{id}")
    public ResponseEntity<ProductCoupon> getProductCouponById(@PathVariable("id") Long productCouponId) {
        ProductCoupon productCoupon = productCouponService.getProductCouponById(productCouponId);
        return new ResponseEntity<>(productCoupon, HttpStatus.OK);
    }

    @GetMapping
    public ResponseEntity<List<ProductCoupon>> getAllProductCoupons() {
        List<ProductCoupon> productCoupons = productCouponService.getAllProductCoupons();
        return new ResponseEntity<>(productCoupons, HttpStatus.OK);
    }

    @PutMapping("{id}")
    public ResponseEntity<ProductCoupon> updateProductCoupon(@PathVariable("id") Long productCouponId, @RequestBody ProductCoupon productCoupon) {
        productCoupon.setId(productCouponId);
        ProductCoupon updatedProductCoupon = productCouponService.updateProductCoupon(productCoupon);
        return new ResponseEntity<>(updatedProductCoupon, HttpStatus.OK);
    }

    @DeleteMapping("{id}")
    public ResponseEntity<String> deleteProductCoupon(@PathVariable("id") Long productCouponId) {
        productCouponService.deleteProductCoupon(productCouponId);
        return new ResponseEntity<>("ProductCoupon successfully deleted!", HttpStatus.OK);
    }
}


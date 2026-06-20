package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.controller;

import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.ProductShippingInfo;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.ProductShippingInfoService;

import java.util.List;


@RestController
@AllArgsConstructor
@RequestMapping("api/productShippingInfos")
public class ProductShippingInfoController {

    private ProductShippingInfoService productShippingInfoService;

    @PostMapping
    public ResponseEntity<ProductShippingInfo> createProductShippingInfo(@RequestBody ProductShippingInfo productShippingInfo) {
        ProductShippingInfo savedProductShippingInfo = productShippingInfoService.createProductShippingInfo(productShippingInfo);
        return new ResponseEntity<>(savedProductShippingInfo, HttpStatus.CREATED);
    }

    @GetMapping("{id}")
    public ResponseEntity<ProductShippingInfo> getProductShippingInfoById(@PathVariable("id") Long productShippingInfoId) {
        ProductShippingInfo productShippingInfo = productShippingInfoService.getProductShippingInfoById(productShippingInfoId);
        return new ResponseEntity<>(productShippingInfo, HttpStatus.OK);
    }

    @GetMapping
    public ResponseEntity<List<ProductShippingInfo>> getAllProductShippingInfos() {
        List<ProductShippingInfo> productShippingInfos = productShippingInfoService.getAllProductShippingInfos();
        return new ResponseEntity<>(productShippingInfos, HttpStatus.OK);
    }

    @PutMapping("{id}")
    public ResponseEntity<ProductShippingInfo> updateProductShippingInfo(@PathVariable("id") Long productShippingInfoId, @RequestBody ProductShippingInfo productShippingInfo) {
        productShippingInfo.setId(productShippingInfoId);
        ProductShippingInfo updatedProductShippingInfo = productShippingInfoService.updateProductShippingInfo(productShippingInfo);
        return new ResponseEntity<>(updatedProductShippingInfo, HttpStatus.OK);
    }

    @DeleteMapping("{id}")
    public ResponseEntity<String> deleteProductShippingInfo(@PathVariable("id") Long productShippingInfoId) {
        productShippingInfoService.deleteProductShippingInfo(productShippingInfoId);
        return new ResponseEntity<>("ProductShippingInfo successfully deleted!", HttpStatus.OK);
    }
}


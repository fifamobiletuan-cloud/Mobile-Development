package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.controller;

import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.ProductAttributeValue;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.ProductAttributeValueService;

import java.util.List;


@RestController
@AllArgsConstructor
@RequestMapping("api/productAttributeValues")
public class ProductAttributeValueController {

    private ProductAttributeValueService productAttributeValueService;

    @PostMapping
    public ResponseEntity<ProductAttributeValue> createProductAttributeValue(@RequestBody ProductAttributeValue productAttributeValue) {
        ProductAttributeValue savedProductAttributeValue = productAttributeValueService.createProductAttributeValue(productAttributeValue);
        return new ResponseEntity<>(savedProductAttributeValue, HttpStatus.CREATED);
    }

    @GetMapping("{id}")
    public ResponseEntity<ProductAttributeValue> getProductAttributeValueById(@PathVariable("id") Long productAttributeValueId) {
        ProductAttributeValue productAttributeValue = productAttributeValueService.getProductAttributeValueById(productAttributeValueId);
        return new ResponseEntity<>(productAttributeValue, HttpStatus.OK);
    }

    @GetMapping
    public ResponseEntity<List<ProductAttributeValue>> getAllProductAttributeValues() {
        List<ProductAttributeValue> productAttributeValues = productAttributeValueService.getAllProductAttributeValues();
        return new ResponseEntity<>(productAttributeValues, HttpStatus.OK);
    }

    @PutMapping("{id}")
    public ResponseEntity<ProductAttributeValue> updateProductAttributeValue(@PathVariable("id") Long productAttributeValueId, @RequestBody ProductAttributeValue productAttributeValue) {
        productAttributeValue.setId(productAttributeValueId);
        ProductAttributeValue updatedProductAttributeValue = productAttributeValueService.updateProductAttributeValue(productAttributeValue);
        return new ResponseEntity<>(updatedProductAttributeValue, HttpStatus.OK);
    }

    @DeleteMapping("{id}")
    public ResponseEntity<String> deleteProductAttributeValue(@PathVariable("id") Long productAttributeValueId) {
        productAttributeValueService.deleteProductAttributeValue(productAttributeValueId);
        return new ResponseEntity<>("ProductAttributeValue successfully deleted!", HttpStatus.OK);
    }
}


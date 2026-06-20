package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.controller;

import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.ProductAttribute;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.ProductAttributeService;

import java.util.List;


@RestController
@AllArgsConstructor
@RequestMapping("api/productAttributes")
public class ProductAttributeController {

    private ProductAttributeService productAttributeService;

    @PostMapping
    public ResponseEntity<ProductAttribute> createProductAttribute(@RequestBody ProductAttribute productAttribute) {
        ProductAttribute savedProductAttribute = productAttributeService.createProductAttribute(productAttribute);
        return new ResponseEntity<>(savedProductAttribute, HttpStatus.CREATED);
    }

    @GetMapping("{id}")
    public ResponseEntity<ProductAttribute> getProductAttributeById(@PathVariable("id") Long productAttributeId) {
        ProductAttribute productAttribute = productAttributeService.getProductAttributeById(productAttributeId);
        return new ResponseEntity<>(productAttribute, HttpStatus.OK);
    }

    @GetMapping
    public ResponseEntity<List<ProductAttribute>> getAllProductAttributes() {
        List<ProductAttribute> productAttributes = productAttributeService.getAllProductAttributes();
        return new ResponseEntity<>(productAttributes, HttpStatus.OK);
    }

    @PutMapping("{id}")
    public ResponseEntity<ProductAttribute> updateProductAttribute(@PathVariable("id") Long productAttributeId, @RequestBody ProductAttribute productAttribute) {
        productAttribute.setId(productAttributeId);
        ProductAttribute updatedProductAttribute = productAttributeService.updateProductAttribute(productAttribute);
        return new ResponseEntity<>(updatedProductAttribute, HttpStatus.OK);
    }

    @DeleteMapping("{id}")
    public ResponseEntity<String> deleteProductAttribute(@PathVariable("id") Long productAttributeId) {
        productAttributeService.deleteProductAttribute(productAttributeId);
        return new ResponseEntity<>("ProductAttribute successfully deleted!", HttpStatus.OK);
    }
}


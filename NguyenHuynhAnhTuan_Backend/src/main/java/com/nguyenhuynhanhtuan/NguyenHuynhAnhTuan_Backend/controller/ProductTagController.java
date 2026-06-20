package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.controller;

import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.ProductTag;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.ProductTagService;

import java.util.List;


@RestController
@AllArgsConstructor
@RequestMapping("api/productTags")
public class ProductTagController {

    private ProductTagService productTagService;

    @PostMapping
    public ResponseEntity<ProductTag> createProductTag(@RequestBody ProductTag productTag) {
        ProductTag savedProductTag = productTagService.createProductTag(productTag);
        return new ResponseEntity<>(savedProductTag, HttpStatus.CREATED);
    }

    @GetMapping("{id}")
    public ResponseEntity<ProductTag> getProductTagById(@PathVariable("id") Long productTagId) {
        ProductTag productTag = productTagService.getProductTagById(productTagId);
        return new ResponseEntity<>(productTag, HttpStatus.OK);
    }

    @GetMapping
    public ResponseEntity<List<ProductTag>> getAllProductTags() {
        List<ProductTag> productTags = productTagService.getAllProductTags();
        return new ResponseEntity<>(productTags, HttpStatus.OK);
    }

    @PutMapping("{id}")
    public ResponseEntity<ProductTag> updateProductTag(@PathVariable("id") Long productTagId, @RequestBody ProductTag productTag) {
        productTag.setId(productTagId);
        ProductTag updatedProductTag = productTagService.updateProductTag(productTag);
        return new ResponseEntity<>(updatedProductTag, HttpStatus.OK);
    }

    @DeleteMapping("{id}")
    public ResponseEntity<String> deleteProductTag(@PathVariable("id") Long productTagId) {
        productTagService.deleteProductTag(productTagId);
        return new ResponseEntity<>("ProductTag successfully deleted!", HttpStatus.OK);
    }
}


package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.controller;

import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.ProductCategory;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.ProductCategoryService;

import java.util.List;


@RestController
@AllArgsConstructor
@RequestMapping("api/productCategorys")
public class ProductCategoryController {

    private ProductCategoryService productCategoryService;

    @PostMapping
    public ResponseEntity<ProductCategory> createProductCategory(@RequestBody ProductCategory productCategory) {
        ProductCategory savedProductCategory = productCategoryService.createProductCategory(productCategory);
        return new ResponseEntity<>(savedProductCategory, HttpStatus.CREATED);
    }

    @GetMapping("{id}")
    public ResponseEntity<ProductCategory> getProductCategoryById(@PathVariable("id") Long productCategoryId) {
        ProductCategory productCategory = productCategoryService.getProductCategoryById(productCategoryId);
        return new ResponseEntity<>(productCategory, HttpStatus.OK);
    }

    @GetMapping
    public ResponseEntity<List<ProductCategory>> getAllProductCategorys() {
        List<ProductCategory> productCategorys = productCategoryService.getAllProductCategorys();
        return new ResponseEntity<>(productCategorys, HttpStatus.OK);
    }

    @PutMapping("{id}")
    public ResponseEntity<ProductCategory> updateProductCategory(@PathVariable("id") Long productCategoryId, @RequestBody ProductCategory productCategory) {
        productCategory.setId(productCategoryId);
        ProductCategory updatedProductCategory = productCategoryService.updateProductCategory(productCategory);
        return new ResponseEntity<>(updatedProductCategory, HttpStatus.OK);
    }

    @DeleteMapping("{id}")
    public ResponseEntity<String> deleteProductCategory(@PathVariable("id") Long productCategoryId) {
        productCategoryService.deleteProductCategory(productCategoryId);
        return new ResponseEntity<>("ProductCategory successfully deleted!", HttpStatus.OK);
    }
}


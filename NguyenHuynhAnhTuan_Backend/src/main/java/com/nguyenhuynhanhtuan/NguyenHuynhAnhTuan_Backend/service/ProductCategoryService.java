package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;

import java.util.List;


import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.ProductCategory;

public interface ProductCategoryService {
    ProductCategory createProductCategory(ProductCategory productCategory);
    ProductCategory getProductCategoryById(Long productCategoryId);
    List<ProductCategory> getAllProductCategorys();
    ProductCategory updateProductCategory(ProductCategory productCategory);
    void deleteProductCategory(Long productCategoryId);
}


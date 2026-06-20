package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.impl;

import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.ProductCategory;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.ProductCategoryRepository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.ProductCategoryService;

import java.util.List;


@Service
@AllArgsConstructor
public class ProductCategoryServiceImpl implements ProductCategoryService {

    private ProductCategoryRepository productCategoryRepository;

    @Override
    public ProductCategory createProductCategory(ProductCategory productCategory) {
        return productCategoryRepository.save(productCategory);
    }

    @Override
    public ProductCategory getProductCategoryById(Long productCategoryId) {
        return productCategoryRepository.findById(productCategoryId).orElse(null);
    }

    @Override
    public List<ProductCategory> getAllProductCategorys() {
        return productCategoryRepository.findAll();
    }

    @Override
    public ProductCategory updateProductCategory(ProductCategory productCategory) {
        return productCategoryRepository.save(productCategory);
    }

    @Override
    public void deleteProductCategory(Long productCategoryId) {
        productCategoryRepository.deleteById(productCategoryId);
    }
}


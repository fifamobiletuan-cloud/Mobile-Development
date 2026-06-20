package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;

import java.util.List;
import java.util.UUID;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Product;

public interface ProductService {
    Product createProduct(Product product);
    Product getProductById(UUID productId);
    List<Product> getAllProducts();
    Product updateProduct(Product product);
    void deleteProduct(UUID productId);
}

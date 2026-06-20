package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;

import java.util.List;


import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.ProductAttribute;

public interface ProductAttributeService {
    ProductAttribute createProductAttribute(ProductAttribute productAttribute);
    ProductAttribute getProductAttributeById(Long productAttributeId);
    List<ProductAttribute> getAllProductAttributes();
    ProductAttribute updateProductAttribute(ProductAttribute productAttribute);
    void deleteProductAttribute(Long productAttributeId);
}


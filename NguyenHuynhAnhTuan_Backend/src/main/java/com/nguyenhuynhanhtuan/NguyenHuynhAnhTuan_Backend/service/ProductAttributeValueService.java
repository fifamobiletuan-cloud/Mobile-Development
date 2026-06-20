package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;

import java.util.List;


import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.ProductAttributeValue;

public interface ProductAttributeValueService {
    ProductAttributeValue createProductAttributeValue(ProductAttributeValue productAttributeValue);
    ProductAttributeValue getProductAttributeValueById(Long productAttributeValueId);
    List<ProductAttributeValue> getAllProductAttributeValues();
    ProductAttributeValue updateProductAttributeValue(ProductAttributeValue productAttributeValue);
    void deleteProductAttributeValue(Long productAttributeValueId);
}


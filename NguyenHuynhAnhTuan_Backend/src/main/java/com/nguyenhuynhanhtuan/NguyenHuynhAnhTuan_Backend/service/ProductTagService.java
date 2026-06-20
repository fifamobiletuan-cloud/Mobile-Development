package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;

import java.util.List;


import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.ProductTag;

public interface ProductTagService {
    ProductTag createProductTag(ProductTag productTag);
    ProductTag getProductTagById(Long productTagId);
    List<ProductTag> getAllProductTags();
    ProductTag updateProductTag(ProductTag productTag);
    void deleteProductTag(Long productTagId);
}


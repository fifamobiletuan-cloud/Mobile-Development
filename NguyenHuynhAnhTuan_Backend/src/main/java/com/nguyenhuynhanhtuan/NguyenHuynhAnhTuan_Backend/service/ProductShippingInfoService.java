package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;

import java.util.List;


import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.ProductShippingInfo;

public interface ProductShippingInfoService {
    ProductShippingInfo createProductShippingInfo(ProductShippingInfo productShippingInfo);
    ProductShippingInfo getProductShippingInfoById(Long productShippingInfoId);
    List<ProductShippingInfo> getAllProductShippingInfos();
    ProductShippingInfo updateProductShippingInfo(ProductShippingInfo productShippingInfo);
    void deleteProductShippingInfo(Long productShippingInfoId);
}


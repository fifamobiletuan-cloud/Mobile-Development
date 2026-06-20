package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.impl;

import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.ProductShippingInfo;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.ProductShippingInfoRepository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.ProductShippingInfoService;

import java.util.List;


@Service
@AllArgsConstructor
public class ProductShippingInfoServiceImpl implements ProductShippingInfoService {

    private ProductShippingInfoRepository productShippingInfoRepository;

    @Override
    public ProductShippingInfo createProductShippingInfo(ProductShippingInfo productShippingInfo) {
        return productShippingInfoRepository.save(productShippingInfo);
    }

    @Override
    public ProductShippingInfo getProductShippingInfoById(Long productShippingInfoId) {
        return productShippingInfoRepository.findById(productShippingInfoId).orElse(null);
    }

    @Override
    public List<ProductShippingInfo> getAllProductShippingInfos() {
        return productShippingInfoRepository.findAll();
    }

    @Override
    public ProductShippingInfo updateProductShippingInfo(ProductShippingInfo productShippingInfo) {
        return productShippingInfoRepository.save(productShippingInfo);
    }

    @Override
    public void deleteProductShippingInfo(Long productShippingInfoId) {
        productShippingInfoRepository.deleteById(productShippingInfoId);
    }
}


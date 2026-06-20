package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.impl;

import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.ProductAttributeValue;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.ProductAttributeValueRepository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.ProductAttributeValueService;

import java.util.List;


@Service
@AllArgsConstructor
public class ProductAttributeValueServiceImpl implements ProductAttributeValueService {

    private ProductAttributeValueRepository productAttributeValueRepository;

    @Override
    public ProductAttributeValue createProductAttributeValue(ProductAttributeValue productAttributeValue) {
        return productAttributeValueRepository.save(productAttributeValue);
    }

    @Override
    public ProductAttributeValue getProductAttributeValueById(Long productAttributeValueId) {
        return productAttributeValueRepository.findById(productAttributeValueId).orElse(null);
    }

    @Override
    public List<ProductAttributeValue> getAllProductAttributeValues() {
        return productAttributeValueRepository.findAll();
    }

    @Override
    public ProductAttributeValue updateProductAttributeValue(ProductAttributeValue productAttributeValue) {
        return productAttributeValueRepository.save(productAttributeValue);
    }

    @Override
    public void deleteProductAttributeValue(Long productAttributeValueId) {
        productAttributeValueRepository.deleteById(productAttributeValueId);
    }
}


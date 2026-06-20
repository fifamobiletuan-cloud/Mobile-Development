package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.impl;

import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.ProductAttribute;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.ProductAttributeRepository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.ProductAttributeService;

import java.util.List;


@Service
@AllArgsConstructor
public class ProductAttributeServiceImpl implements ProductAttributeService {

    private ProductAttributeRepository productAttributeRepository;

    @Override
    public ProductAttribute createProductAttribute(ProductAttribute productAttribute) {
        return productAttributeRepository.save(productAttribute);
    }

    @Override
    public ProductAttribute getProductAttributeById(Long productAttributeId) {
        return productAttributeRepository.findById(productAttributeId).orElse(null);
    }

    @Override
    public List<ProductAttribute> getAllProductAttributes() {
        return productAttributeRepository.findAll();
    }

    @Override
    public ProductAttribute updateProductAttribute(ProductAttribute productAttribute) {
        return productAttributeRepository.save(productAttribute);
    }

    @Override
    public void deleteProductAttribute(Long productAttributeId) {
        productAttributeRepository.deleteById(productAttributeId);
    }
}


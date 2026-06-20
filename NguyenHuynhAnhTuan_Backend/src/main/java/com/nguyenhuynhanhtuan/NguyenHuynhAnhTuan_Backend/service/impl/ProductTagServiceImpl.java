package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.impl;

import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.ProductTag;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.ProductTagRepository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.ProductTagService;

import java.util.List;


@Service
@AllArgsConstructor
public class ProductTagServiceImpl implements ProductTagService {

    private ProductTagRepository productTagRepository;

    @Override
    public ProductTag createProductTag(ProductTag productTag) {
        return productTagRepository.save(productTag);
    }

    @Override
    public ProductTag getProductTagById(Long productTagId) {
        return productTagRepository.findById(productTagId).orElse(null);
    }

    @Override
    public List<ProductTag> getAllProductTags() {
        return productTagRepository.findAll();
    }

    @Override
    public ProductTag updateProductTag(ProductTag productTag) {
        return productTagRepository.save(productTag);
    }

    @Override
    public void deleteProductTag(Long productTagId) {
        productTagRepository.deleteById(productTagId);
    }
}


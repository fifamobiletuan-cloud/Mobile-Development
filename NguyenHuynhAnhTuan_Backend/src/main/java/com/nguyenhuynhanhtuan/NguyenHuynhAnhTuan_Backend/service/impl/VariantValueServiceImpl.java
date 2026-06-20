package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.impl;

import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.VariantValue;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.VariantValueRepository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.VariantValueService;

import java.util.List;


@Service
@AllArgsConstructor
public class VariantValueServiceImpl implements VariantValueService {

    private VariantValueRepository variantValueRepository;

    @Override
    public VariantValue createVariantValue(VariantValue variantValue) {
        return variantValueRepository.save(variantValue);
    }

    @Override
    public VariantValue getVariantValueById(Long variantValueId) {
        return variantValueRepository.findById(variantValueId).orElse(null);
    }

    @Override
    public List<VariantValue> getAllVariantValues() {
        return variantValueRepository.findAll();
    }

    @Override
    public VariantValue updateVariantValue(VariantValue variantValue) {
        return variantValueRepository.save(variantValue);
    }

    @Override
    public void deleteVariantValue(Long variantValueId) {
        variantValueRepository.deleteById(variantValueId);
    }
}


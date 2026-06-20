package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.impl;

import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Variant;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.VariantRepository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.VariantService;

import java.util.List;


@Service
@AllArgsConstructor
public class VariantServiceImpl implements VariantService {

    private VariantRepository variantRepository;

    @Override
    public Variant createVariant(Variant variant) {
        return variantRepository.save(variant);
    }

    @Override
    public Variant getVariantById(Long variantId) {
        return variantRepository.findById(variantId).orElse(null);
    }

    @Override
    public List<Variant> getAllVariants() {
        return variantRepository.findAll();
    }

    @Override
    public Variant updateVariant(Variant variant) {
        return variantRepository.save(variant);
    }

    @Override
    public void deleteVariant(Long variantId) {
        variantRepository.deleteById(variantId);
    }
}


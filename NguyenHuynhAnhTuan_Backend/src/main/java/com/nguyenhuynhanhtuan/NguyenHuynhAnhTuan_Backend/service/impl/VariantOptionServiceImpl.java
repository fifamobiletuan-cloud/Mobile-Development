package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.impl;

import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.VariantOption;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.VariantOptionRepository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.VariantOptionService;

import java.util.List;


@Service
@AllArgsConstructor
public class VariantOptionServiceImpl implements VariantOptionService {

    private VariantOptionRepository variantOptionRepository;

    @Override
    public VariantOption createVariantOption(VariantOption variantOption) {
        return variantOptionRepository.save(variantOption);
    }

    @Override
    public VariantOption getVariantOptionById(Long variantOptionId) {
        return variantOptionRepository.findById(variantOptionId).orElse(null);
    }

    @Override
    public List<VariantOption> getAllVariantOptions() {
        return variantOptionRepository.findAll();
    }

    @Override
    public VariantOption updateVariantOption(VariantOption variantOption) {
        return variantOptionRepository.save(variantOption);
    }

    @Override
    public void deleteVariantOption(Long variantOptionId) {
        variantOptionRepository.deleteById(variantOptionId);
    }
}


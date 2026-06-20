package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;

import java.util.List;


import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.VariantOption;

public interface VariantOptionService {
    VariantOption createVariantOption(VariantOption variantOption);
    VariantOption getVariantOptionById(Long variantOptionId);
    List<VariantOption> getAllVariantOptions();
    VariantOption updateVariantOption(VariantOption variantOption);
    void deleteVariantOption(Long variantOptionId);
}


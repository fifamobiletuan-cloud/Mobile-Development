package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;

import java.util.List;


import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Variant;

public interface VariantService {
    Variant createVariant(Variant variant);
    Variant getVariantById(Long variantId);
    List<Variant> getAllVariants();
    Variant updateVariant(Variant variant);
    void deleteVariant(Long variantId);
}


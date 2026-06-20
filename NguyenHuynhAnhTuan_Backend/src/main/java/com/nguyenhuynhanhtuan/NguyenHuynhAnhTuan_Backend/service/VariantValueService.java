package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;

import java.util.List;


import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.VariantValue;

public interface VariantValueService {
    VariantValue createVariantValue(VariantValue variantValue);
    VariantValue getVariantValueById(Long variantValueId);
    List<VariantValue> getAllVariantValues();
    VariantValue updateVariantValue(VariantValue variantValue);
    void deleteVariantValue(Long variantValueId);
}


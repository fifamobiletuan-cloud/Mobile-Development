package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;

import java.util.List;


import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.ShippingRate;

public interface ShippingRateService {
    ShippingRate createShippingRate(ShippingRate shippingRate);
    ShippingRate getShippingRateById(Long shippingRateId);
    List<ShippingRate> getAllShippingRates();
    ShippingRate updateShippingRate(ShippingRate shippingRate);
    void deleteShippingRate(Long shippingRateId);
}


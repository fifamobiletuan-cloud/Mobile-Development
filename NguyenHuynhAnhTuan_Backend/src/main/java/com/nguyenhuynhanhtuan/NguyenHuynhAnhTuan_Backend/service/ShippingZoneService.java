package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;

import java.util.List;


import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.ShippingZone;

public interface ShippingZoneService {
    ShippingZone createShippingZone(ShippingZone shippingZone);
    ShippingZone getShippingZoneById(Long shippingZoneId);
    List<ShippingZone> getAllShippingZones();
    ShippingZone updateShippingZone(ShippingZone shippingZone);
    void deleteShippingZone(Long shippingZoneId);
}


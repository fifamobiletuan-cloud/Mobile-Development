package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.impl;

import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.ShippingZone;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.ShippingZoneRepository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.ShippingZoneService;

import java.util.List;


@Service
@AllArgsConstructor
public class ShippingZoneServiceImpl implements ShippingZoneService {

    private ShippingZoneRepository shippingZoneRepository;

    @Override
    public ShippingZone createShippingZone(ShippingZone shippingZone) {
        return shippingZoneRepository.save(shippingZone);
    }

    @Override
    public ShippingZone getShippingZoneById(Long shippingZoneId) {
        return shippingZoneRepository.findById(shippingZoneId).orElse(null);
    }

    @Override
    public List<ShippingZone> getAllShippingZones() {
        return shippingZoneRepository.findAll();
    }

    @Override
    public ShippingZone updateShippingZone(ShippingZone shippingZone) {
        return shippingZoneRepository.save(shippingZone);
    }

    @Override
    public void deleteShippingZone(Long shippingZoneId) {
        shippingZoneRepository.deleteById(shippingZoneId);
    }
}


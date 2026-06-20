package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.impl;

import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.ShippingRate;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.ShippingRateRepository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.ShippingRateService;

import java.util.List;


@Service
@AllArgsConstructor
public class ShippingRateServiceImpl implements ShippingRateService {

    private ShippingRateRepository shippingRateRepository;

    @Override
    public ShippingRate createShippingRate(ShippingRate shippingRate) {
        return shippingRateRepository.save(shippingRate);
    }

    @Override
    public ShippingRate getShippingRateById(Long shippingRateId) {
        return shippingRateRepository.findById(shippingRateId).orElse(null);
    }

    @Override
    public List<ShippingRate> getAllShippingRates() {
        return shippingRateRepository.findAll();
    }

    @Override
    public ShippingRate updateShippingRate(ShippingRate shippingRate) {
        return shippingRateRepository.save(shippingRate);
    }

    @Override
    public void deleteShippingRate(Long shippingRateId) {
        shippingRateRepository.deleteById(shippingRateId);
    }
}


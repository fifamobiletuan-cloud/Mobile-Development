package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.controller;

import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.ShippingRate;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.ShippingRateService;

import java.util.List;


@RestController
@AllArgsConstructor
@RequestMapping("api/shippingRates")
public class ShippingRateController {

    private ShippingRateService shippingRateService;

    @PostMapping
    public ResponseEntity<ShippingRate> createShippingRate(@RequestBody ShippingRate shippingRate) {
        ShippingRate savedShippingRate = shippingRateService.createShippingRate(shippingRate);
        return new ResponseEntity<>(savedShippingRate, HttpStatus.CREATED);
    }

    @GetMapping("{id}")
    public ResponseEntity<ShippingRate> getShippingRateById(@PathVariable("id") Long shippingRateId) {
        ShippingRate shippingRate = shippingRateService.getShippingRateById(shippingRateId);
        return new ResponseEntity<>(shippingRate, HttpStatus.OK);
    }

    @GetMapping
    public ResponseEntity<List<ShippingRate>> getAllShippingRates() {
        List<ShippingRate> shippingRates = shippingRateService.getAllShippingRates();
        return new ResponseEntity<>(shippingRates, HttpStatus.OK);
    }

    @PutMapping("{id}")
    public ResponseEntity<ShippingRate> updateShippingRate(@PathVariable("id") Long shippingRateId, @RequestBody ShippingRate shippingRate) {
        shippingRate.setId(shippingRateId);
        ShippingRate updatedShippingRate = shippingRateService.updateShippingRate(shippingRate);
        return new ResponseEntity<>(updatedShippingRate, HttpStatus.OK);
    }

    @DeleteMapping("{id}")
    public ResponseEntity<String> deleteShippingRate(@PathVariable("id") Long shippingRateId) {
        shippingRateService.deleteShippingRate(shippingRateId);
        return new ResponseEntity<>("ShippingRate successfully deleted!", HttpStatus.OK);
    }
}


package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.controller;

import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.ShippingZone;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.ShippingZoneService;

import java.util.List;


@RestController
@AllArgsConstructor
@RequestMapping("api/shippingZones")
public class ShippingZoneController {

    private ShippingZoneService shippingZoneService;

    @PostMapping
    public ResponseEntity<ShippingZone> createShippingZone(@RequestBody ShippingZone shippingZone) {
        ShippingZone savedShippingZone = shippingZoneService.createShippingZone(shippingZone);
        return new ResponseEntity<>(savedShippingZone, HttpStatus.CREATED);
    }

    @GetMapping("{id}")
    public ResponseEntity<ShippingZone> getShippingZoneById(@PathVariable("id") Long shippingZoneId) {
        ShippingZone shippingZone = shippingZoneService.getShippingZoneById(shippingZoneId);
        return new ResponseEntity<>(shippingZone, HttpStatus.OK);
    }

    @GetMapping
    public ResponseEntity<List<ShippingZone>> getAllShippingZones() {
        List<ShippingZone> shippingZones = shippingZoneService.getAllShippingZones();
        return new ResponseEntity<>(shippingZones, HttpStatus.OK);
    }

    @PutMapping("{id}")
    public ResponseEntity<ShippingZone> updateShippingZone(@PathVariable("id") Long shippingZoneId, @RequestBody ShippingZone shippingZone) {
        shippingZone.setId(shippingZoneId);
        ShippingZone updatedShippingZone = shippingZoneService.updateShippingZone(shippingZone);
        return new ResponseEntity<>(updatedShippingZone, HttpStatus.OK);
    }

    @DeleteMapping("{id}")
    public ResponseEntity<String> deleteShippingZone(@PathVariable("id") Long shippingZoneId) {
        shippingZoneService.deleteShippingZone(shippingZoneId);
        return new ResponseEntity<>("ShippingZone successfully deleted!", HttpStatus.OK);
    }
}


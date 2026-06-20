package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.controller;

import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.VariantValue;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.VariantValueService;

import java.util.List;


@RestController
@AllArgsConstructor
@RequestMapping("api/variantValues")
public class VariantValueController {

    private VariantValueService variantValueService;

    @PostMapping
    public ResponseEntity<VariantValue> createVariantValue(@RequestBody VariantValue variantValue) {
        VariantValue savedVariantValue = variantValueService.createVariantValue(variantValue);
        return new ResponseEntity<>(savedVariantValue, HttpStatus.CREATED);
    }

    @GetMapping("{id}")
    public ResponseEntity<VariantValue> getVariantValueById(@PathVariable("id") Long variantValueId) {
        VariantValue variantValue = variantValueService.getVariantValueById(variantValueId);
        return new ResponseEntity<>(variantValue, HttpStatus.OK);
    }

    @GetMapping
    public ResponseEntity<List<VariantValue>> getAllVariantValues() {
        List<VariantValue> variantValues = variantValueService.getAllVariantValues();
        return new ResponseEntity<>(variantValues, HttpStatus.OK);
    }

    @PutMapping("{id}")
    public ResponseEntity<VariantValue> updateVariantValue(@PathVariable("id") Long variantValueId, @RequestBody VariantValue variantValue) {
        variantValue.setId(variantValueId);
        VariantValue updatedVariantValue = variantValueService.updateVariantValue(variantValue);
        return new ResponseEntity<>(updatedVariantValue, HttpStatus.OK);
    }

    @DeleteMapping("{id}")
    public ResponseEntity<String> deleteVariantValue(@PathVariable("id") Long variantValueId) {
        variantValueService.deleteVariantValue(variantValueId);
        return new ResponseEntity<>("VariantValue successfully deleted!", HttpStatus.OK);
    }
}


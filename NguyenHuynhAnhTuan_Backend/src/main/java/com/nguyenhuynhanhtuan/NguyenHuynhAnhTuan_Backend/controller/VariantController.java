package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.controller;

import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Variant;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.VariantService;

import java.util.List;


@RestController
@AllArgsConstructor
@RequestMapping("api/variants")
public class VariantController {

    private VariantService variantService;

    @PostMapping
    public ResponseEntity<Variant> createVariant(@RequestBody Variant variant) {
        Variant savedVariant = variantService.createVariant(variant);
        return new ResponseEntity<>(savedVariant, HttpStatus.CREATED);
    }

    @GetMapping("{id}")
    public ResponseEntity<Variant> getVariantById(@PathVariable("id") Long variantId) {
        Variant variant = variantService.getVariantById(variantId);
        return new ResponseEntity<>(variant, HttpStatus.OK);
    }

    @GetMapping
    public ResponseEntity<List<Variant>> getAllVariants() {
        List<Variant> variants = variantService.getAllVariants();
        return new ResponseEntity<>(variants, HttpStatus.OK);
    }

    @PutMapping("{id}")
    public ResponseEntity<Variant> updateVariant(@PathVariable("id") Long variantId, @RequestBody Variant variant) {
        variant.setId(variantId);
        Variant updatedVariant = variantService.updateVariant(variant);
        return new ResponseEntity<>(updatedVariant, HttpStatus.OK);
    }

    @DeleteMapping("{id}")
    public ResponseEntity<String> deleteVariant(@PathVariable("id") Long variantId) {
        variantService.deleteVariant(variantId);
        return new ResponseEntity<>("Variant successfully deleted!", HttpStatus.OK);
    }
}


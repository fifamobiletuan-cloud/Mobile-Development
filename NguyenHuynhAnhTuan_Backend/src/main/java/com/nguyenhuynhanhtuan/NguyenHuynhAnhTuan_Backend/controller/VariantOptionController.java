package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.controller;

import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.VariantOption;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.VariantOptionService;

import java.util.List;


@RestController
@AllArgsConstructor
@RequestMapping("api/variantOptions")
public class VariantOptionController {

    private VariantOptionService variantOptionService;

    @PostMapping
    public ResponseEntity<VariantOption> createVariantOption(@RequestBody VariantOption variantOption) {
        VariantOption savedVariantOption = variantOptionService.createVariantOption(variantOption);
        return new ResponseEntity<>(savedVariantOption, HttpStatus.CREATED);
    }

    @GetMapping("{id}")
    public ResponseEntity<VariantOption> getVariantOptionById(@PathVariable("id") Long variantOptionId) {
        VariantOption variantOption = variantOptionService.getVariantOptionById(variantOptionId);
        return new ResponseEntity<>(variantOption, HttpStatus.OK);
    }

    @GetMapping
    public ResponseEntity<List<VariantOption>> getAllVariantOptions() {
        List<VariantOption> variantOptions = variantOptionService.getAllVariantOptions();
        return new ResponseEntity<>(variantOptions, HttpStatus.OK);
    }

    @PutMapping("{id}")
    public ResponseEntity<VariantOption> updateVariantOption(@PathVariable("id") Long variantOptionId, @RequestBody VariantOption variantOption) {
        variantOption.setId(variantOptionId);
        VariantOption updatedVariantOption = variantOptionService.updateVariantOption(variantOption);
        return new ResponseEntity<>(updatedVariantOption, HttpStatus.OK);
    }

    @DeleteMapping("{id}")
    public ResponseEntity<String> deleteVariantOption(@PathVariable("id") Long variantOptionId) {
        variantOptionService.deleteVariantOption(variantOptionId);
        return new ResponseEntity<>("VariantOption successfully deleted!", HttpStatus.OK);
    }
}


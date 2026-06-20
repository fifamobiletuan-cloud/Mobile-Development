package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.controller;

import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.AttributeValue;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.AttributeValueService;

import java.util.List;


@RestController
@AllArgsConstructor
@RequestMapping("api/attributeValues")
public class AttributeValueController {

    private AttributeValueService attributeValueService;

    @PostMapping
    public ResponseEntity<AttributeValue> createAttributeValue(@RequestBody AttributeValue attributeValue) {
        AttributeValue savedAttributeValue = attributeValueService.createAttributeValue(attributeValue);
        return new ResponseEntity<>(savedAttributeValue, HttpStatus.CREATED);
    }

    @GetMapping("{id}")
    public ResponseEntity<AttributeValue> getAttributeValueById(@PathVariable("id") Long attributeValueId) {
        AttributeValue attributeValue = attributeValueService.getAttributeValueById(attributeValueId);
        return new ResponseEntity<>(attributeValue, HttpStatus.OK);
    }

    @GetMapping
    public ResponseEntity<List<AttributeValue>> getAllAttributeValues() {
        List<AttributeValue> attributeValues = attributeValueService.getAllAttributeValues();
        return new ResponseEntity<>(attributeValues, HttpStatus.OK);
    }

    @PutMapping("{id}")
    public ResponseEntity<AttributeValue> updateAttributeValue(@PathVariable("id") Long attributeValueId, @RequestBody AttributeValue attributeValue) {
        attributeValue.setId(attributeValueId);
        AttributeValue updatedAttributeValue = attributeValueService.updateAttributeValue(attributeValue);
        return new ResponseEntity<>(updatedAttributeValue, HttpStatus.OK);
    }

    @DeleteMapping("{id}")
    public ResponseEntity<String> deleteAttributeValue(@PathVariable("id") Long attributeValueId) {
        attributeValueService.deleteAttributeValue(attributeValueId);
        return new ResponseEntity<>("AttributeValue successfully deleted!", HttpStatus.OK);
    }
}


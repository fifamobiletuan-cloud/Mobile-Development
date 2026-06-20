package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.controller;

import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Attribute;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.AttributeService;

import java.util.List;


@RestController
@AllArgsConstructor
@RequestMapping("api/attributes")
public class AttributeController {

    private AttributeService attributeService;

    @PostMapping
    public ResponseEntity<Attribute> createAttribute(@RequestBody Attribute attribute) {
        Attribute savedAttribute = attributeService.createAttribute(attribute);
        return new ResponseEntity<>(savedAttribute, HttpStatus.CREATED);
    }

    @GetMapping("{id}")
    public ResponseEntity<Attribute> getAttributeById(@PathVariable("id") Long attributeId) {
        Attribute attribute = attributeService.getAttributeById(attributeId);
        return new ResponseEntity<>(attribute, HttpStatus.OK);
    }

    @GetMapping
    public ResponseEntity<List<Attribute>> getAllAttributes() {
        List<Attribute> attributes = attributeService.getAllAttributes();
        return new ResponseEntity<>(attributes, HttpStatus.OK);
    }

    @PutMapping("{id}")
    public ResponseEntity<Attribute> updateAttribute(@PathVariable("id") Long attributeId, @RequestBody Attribute attribute) {
        attribute.setId(attributeId);
        Attribute updatedAttribute = attributeService.updateAttribute(attribute);
        return new ResponseEntity<>(updatedAttribute, HttpStatus.OK);
    }

    @DeleteMapping("{id}")
    public ResponseEntity<String> deleteAttribute(@PathVariable("id") Long attributeId) {
        attributeService.deleteAttribute(attributeId);
        return new ResponseEntity<>("Attribute successfully deleted!", HttpStatus.OK);
    }
}


package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.impl;

import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.AttributeValue;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.AttributeValueRepository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.AttributeValueService;

import java.util.List;


@Service
@AllArgsConstructor
public class AttributeValueServiceImpl implements AttributeValueService {

    private AttributeValueRepository attributeValueRepository;

    @Override
    public AttributeValue createAttributeValue(AttributeValue attributeValue) {
        return attributeValueRepository.save(attributeValue);
    }

    @Override
    public AttributeValue getAttributeValueById(Long attributeValueId) {
        return attributeValueRepository.findById(attributeValueId).orElse(null);
    }

    @Override
    public List<AttributeValue> getAllAttributeValues() {
        return attributeValueRepository.findAll();
    }

    @Override
    public AttributeValue updateAttributeValue(AttributeValue attributeValue) {
        return attributeValueRepository.save(attributeValue);
    }

    @Override
    public void deleteAttributeValue(Long attributeValueId) {
        attributeValueRepository.deleteById(attributeValueId);
    }
}


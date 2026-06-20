package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.impl;

import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Attribute;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.AttributeRepository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.AttributeService;

import java.util.List;


@Service
@AllArgsConstructor
public class AttributeServiceImpl implements AttributeService {

    private AttributeRepository attributeRepository;

    @Override
    public Attribute createAttribute(Attribute attribute) {
        return attributeRepository.save(attribute);
    }

    @Override
    public Attribute getAttributeById(Long attributeId) {
        return attributeRepository.findById(attributeId).orElse(null);
    }

    @Override
    public List<Attribute> getAllAttributes() {
        return attributeRepository.findAll();
    }

    @Override
    public Attribute updateAttribute(Attribute attribute) {
        return attributeRepository.save(attribute);
    }

    @Override
    public void deleteAttribute(Long attributeId) {
        attributeRepository.deleteById(attributeId);
    }
}


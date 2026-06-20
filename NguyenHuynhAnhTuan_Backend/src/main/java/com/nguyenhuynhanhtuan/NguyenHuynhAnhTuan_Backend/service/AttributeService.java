package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;

import java.util.List;


import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Attribute;

public interface AttributeService {
    Attribute createAttribute(Attribute attribute);
    Attribute getAttributeById(Long attributeId);
    List<Attribute> getAllAttributes();
    Attribute updateAttribute(Attribute attribute);
    void deleteAttribute(Long attributeId);
}


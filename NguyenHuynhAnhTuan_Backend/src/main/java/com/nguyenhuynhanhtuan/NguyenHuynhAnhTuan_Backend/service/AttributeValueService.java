package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;

import java.util.List;


import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.AttributeValue;

public interface AttributeValueService {
    AttributeValue createAttributeValue(AttributeValue attributeValue);
    AttributeValue getAttributeValueById(Long attributeValueId);
    List<AttributeValue> getAllAttributeValues();
    AttributeValue updateAttributeValue(AttributeValue attributeValue);
    void deleteAttributeValue(Long attributeValueId);
}


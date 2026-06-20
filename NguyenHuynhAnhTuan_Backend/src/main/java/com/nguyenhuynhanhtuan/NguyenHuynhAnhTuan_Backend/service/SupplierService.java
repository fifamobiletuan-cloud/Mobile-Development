package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;

import java.util.List;


import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Supplier;

public interface SupplierService {
    Supplier createSupplier(Supplier supplier);
    Supplier getSupplierById(Long supplierId);
    List<Supplier> getAllSuppliers();
    Supplier updateSupplier(Supplier supplier);
    void deleteSupplier(Long supplierId);
}


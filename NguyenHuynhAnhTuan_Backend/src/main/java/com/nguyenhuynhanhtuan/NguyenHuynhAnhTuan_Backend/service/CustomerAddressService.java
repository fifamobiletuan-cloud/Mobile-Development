package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;

import java.util.List;


import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.CustomerAddress;

public interface CustomerAddressService {
    CustomerAddress createCustomerAddress(CustomerAddress customerAddress);
    CustomerAddress getCustomerAddressById(Long customerAddressId);
    List<CustomerAddress> getAllCustomerAddresss();
    CustomerAddress updateCustomerAddress(CustomerAddress customerAddress);
    void deleteCustomerAddress(Long customerAddressId);
}


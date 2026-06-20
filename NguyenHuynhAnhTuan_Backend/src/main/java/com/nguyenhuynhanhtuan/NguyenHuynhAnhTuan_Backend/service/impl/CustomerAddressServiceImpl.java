package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.impl;

import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.CustomerAddress;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.CustomerAddressRepository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.CustomerAddressService;

import java.util.List;


@Service
@AllArgsConstructor
public class CustomerAddressServiceImpl implements CustomerAddressService {

    private CustomerAddressRepository customerAddressRepository;

    @Override
    public CustomerAddress createCustomerAddress(CustomerAddress customerAddress) {
        return customerAddressRepository.save(customerAddress);
    }

    @Override
    public CustomerAddress getCustomerAddressById(Long customerAddressId) {
        return customerAddressRepository.findById(customerAddressId).orElse(null);
    }

    @Override
    public List<CustomerAddress> getAllCustomerAddresss() {
        return customerAddressRepository.findAll();
    }

    @Override
    public CustomerAddress updateCustomerAddress(CustomerAddress customerAddress) {
        return customerAddressRepository.save(customerAddress);
    }

    @Override
    public void deleteCustomerAddress(Long customerAddressId) {
        customerAddressRepository.deleteById(customerAddressId);
    }
}


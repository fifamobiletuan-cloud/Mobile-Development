package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.controller;

import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.CustomerAddress;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.CustomerAddressService;

import java.util.List;


@RestController
@AllArgsConstructor
@RequestMapping("api/customerAddresss")
public class CustomerAddressController {

    private CustomerAddressService customerAddressService;

    @PostMapping
    public ResponseEntity<CustomerAddress> createCustomerAddress(@RequestBody CustomerAddress customerAddress) {
        CustomerAddress savedCustomerAddress = customerAddressService.createCustomerAddress(customerAddress);
        return new ResponseEntity<>(savedCustomerAddress, HttpStatus.CREATED);
    }

    @GetMapping("{id}")
    public ResponseEntity<CustomerAddress> getCustomerAddressById(@PathVariable("id") Long customerAddressId) {
        CustomerAddress customerAddress = customerAddressService.getCustomerAddressById(customerAddressId);
        return new ResponseEntity<>(customerAddress, HttpStatus.OK);
    }

    @GetMapping
    public ResponseEntity<List<CustomerAddress>> getAllCustomerAddresss() {
        List<CustomerAddress> customerAddresss = customerAddressService.getAllCustomerAddresss();
        return new ResponseEntity<>(customerAddresss, HttpStatus.OK);
    }

    @PutMapping("{id}")
    public ResponseEntity<CustomerAddress> updateCustomerAddress(@PathVariable("id") Long customerAddressId, @RequestBody CustomerAddress customerAddress) {
        customerAddress.setId(customerAddressId);
        CustomerAddress updatedCustomerAddress = customerAddressService.updateCustomerAddress(customerAddress);
        return new ResponseEntity<>(updatedCustomerAddress, HttpStatus.OK);
    }

    @DeleteMapping("{id}")
    public ResponseEntity<String> deleteCustomerAddress(@PathVariable("id") Long customerAddressId) {
        customerAddressService.deleteCustomerAddress(customerAddressId);
        return new ResponseEntity<>("CustomerAddress successfully deleted!", HttpStatus.OK);
    }
}


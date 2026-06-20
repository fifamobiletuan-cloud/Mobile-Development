package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.controller;

import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.StaffAccount;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.StaffAccountService;

import java.util.List;


@RestController
@AllArgsConstructor
@RequestMapping("api/staffAccounts")
public class StaffAccountController {

    private StaffAccountService staffAccountService;

    @PostMapping
    public ResponseEntity<StaffAccount> createStaffAccount(@RequestBody StaffAccount staffAccount) {
        StaffAccount savedStaffAccount = staffAccountService.createStaffAccount(staffAccount);
        return new ResponseEntity<>(savedStaffAccount, HttpStatus.CREATED);
    }

    @GetMapping("{id}")
    public ResponseEntity<StaffAccount> getStaffAccountById(@PathVariable("id") Long staffAccountId) {
        StaffAccount staffAccount = staffAccountService.getStaffAccountById(staffAccountId);
        return new ResponseEntity<>(staffAccount, HttpStatus.OK);
    }

    @GetMapping
    public ResponseEntity<List<StaffAccount>> getAllStaffAccounts() {
        List<StaffAccount> staffAccounts = staffAccountService.getAllStaffAccounts();
        return new ResponseEntity<>(staffAccounts, HttpStatus.OK);
    }

    @PutMapping("{id}")
    public ResponseEntity<StaffAccount> updateStaffAccount(@PathVariable("id") Long staffAccountId, @RequestBody StaffAccount staffAccount) {
        staffAccount.setId(staffAccountId);
        StaffAccount updatedStaffAccount = staffAccountService.updateStaffAccount(staffAccount);
        return new ResponseEntity<>(updatedStaffAccount, HttpStatus.OK);
    }

    @DeleteMapping("{id}")
    public ResponseEntity<String> deleteStaffAccount(@PathVariable("id") Long staffAccountId) {
        staffAccountService.deleteStaffAccount(staffAccountId);
        return new ResponseEntity<>("StaffAccount successfully deleted!", HttpStatus.OK);
    }
}


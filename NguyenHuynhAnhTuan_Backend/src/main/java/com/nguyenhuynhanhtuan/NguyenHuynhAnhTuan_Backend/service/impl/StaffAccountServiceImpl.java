package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.impl;

import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.StaffAccount;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.StaffAccountRepository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.StaffAccountService;

import java.util.List;


@Service
@AllArgsConstructor
public class StaffAccountServiceImpl implements StaffAccountService {

    private StaffAccountRepository staffAccountRepository;

    @Override
    public StaffAccount createStaffAccount(StaffAccount staffAccount) {
        return staffAccountRepository.save(staffAccount);
    }

    @Override
    public StaffAccount getStaffAccountById(Long staffAccountId) {
        return staffAccountRepository.findById(staffAccountId).orElse(null);
    }

    @Override
    public List<StaffAccount> getAllStaffAccounts() {
        return staffAccountRepository.findAll();
    }

    @Override
    public StaffAccount updateStaffAccount(StaffAccount staffAccount) {
        return staffAccountRepository.save(staffAccount);
    }

    @Override
    public void deleteStaffAccount(Long staffAccountId) {
        staffAccountRepository.deleteById(staffAccountId);
    }
}


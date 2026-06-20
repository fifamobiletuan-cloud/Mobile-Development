package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;

import java.util.List;


import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.StaffAccount;

public interface StaffAccountService {
    StaffAccount createStaffAccount(StaffAccount staffAccount);
    StaffAccount getStaffAccountById(Long staffAccountId);
    List<StaffAccount> getAllStaffAccounts();
    StaffAccount updateStaffAccount(StaffAccount staffAccount);
    void deleteStaffAccount(Long staffAccountId);
}


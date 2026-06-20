package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;

import java.util.List;


import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Sell;

public interface SellService {
    Sell createSell(Sell sell);
    Sell getSellById(Long sellId);
    List<Sell> getAllSells();
    Sell updateSell(Sell sell);
    void deleteSell(Long sellId);
}


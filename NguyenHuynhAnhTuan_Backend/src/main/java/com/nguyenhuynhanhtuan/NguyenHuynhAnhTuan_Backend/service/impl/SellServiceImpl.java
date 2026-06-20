package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.impl;

import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Sell;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.SellRepository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.SellService;

import java.util.List;


@Service
@AllArgsConstructor
public class SellServiceImpl implements SellService {

    private SellRepository sellRepository;

    @Override
    public Sell createSell(Sell sell) {
        return sellRepository.save(sell);
    }

    @Override
    public Sell getSellById(Long sellId) {
        return sellRepository.findById(sellId).orElse(null);
    }

    @Override
    public List<Sell> getAllSells() {
        return sellRepository.findAll();
    }

    @Override
    public Sell updateSell(Sell sell) {
        return sellRepository.save(sell);
    }

    @Override
    public void deleteSell(Long sellId) {
        sellRepository.deleteById(sellId);
    }
}


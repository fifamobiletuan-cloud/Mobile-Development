package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.controller;

import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Sell;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.SellService;

import java.util.List;


@RestController
@AllArgsConstructor
@RequestMapping("api/sells")
public class SellController {

    private SellService sellService;

    @PostMapping
    public ResponseEntity<Sell> createSell(@RequestBody Sell sell) {
        Sell savedSell = sellService.createSell(sell);
        return new ResponseEntity<>(savedSell, HttpStatus.CREATED);
    }

    @GetMapping("{id}")
    public ResponseEntity<Sell> getSellById(@PathVariable("id") Long sellId) {
        Sell sell = sellService.getSellById(sellId);
        return new ResponseEntity<>(sell, HttpStatus.OK);
    }

    @GetMapping
    public ResponseEntity<List<Sell>> getAllSells() {
        List<Sell> sells = sellService.getAllSells();
        return new ResponseEntity<>(sells, HttpStatus.OK);
    }

    @PutMapping("{id}")
    public ResponseEntity<Sell> updateSell(@PathVariable("id") Long sellId, @RequestBody Sell sell) {
        sell.setId(sellId);
        Sell updatedSell = sellService.updateSell(sell);
        return new ResponseEntity<>(updatedSell, HttpStatus.OK);
    }

    @DeleteMapping("{id}")
    public ResponseEntity<String> deleteSell(@PathVariable("id") Long sellId) {
        sellService.deleteSell(sellId);
        return new ResponseEntity<>("Sell successfully deleted!", HttpStatus.OK);
    }
}


package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.controller;

import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.CardItem;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.CardItemService;

import java.util.List;


@RestController
@AllArgsConstructor
@RequestMapping("api/cardItems")
public class CardItemController {

    private CardItemService cardItemService;

    @PostMapping
    public ResponseEntity<CardItem> createCardItem(@RequestBody CardItem cardItem) {
        CardItem savedCardItem = cardItemService.createCardItem(cardItem);
        return new ResponseEntity<>(savedCardItem, HttpStatus.CREATED);
    }

    @GetMapping("{id}")
    public ResponseEntity<CardItem> getCardItemById(@PathVariable("id") Long cardItemId) {
        CardItem cardItem = cardItemService.getCardItemById(cardItemId);
        return new ResponseEntity<>(cardItem, HttpStatus.OK);
    }

    @GetMapping
    public ResponseEntity<List<CardItem>> getAllCardItems() {
        List<CardItem> cardItems = cardItemService.getAllCardItems();
        return new ResponseEntity<>(cardItems, HttpStatus.OK);
    }

    @PutMapping("{id}")
    public ResponseEntity<CardItem> updateCardItem(@PathVariable("id") Long cardItemId, @RequestBody CardItem cardItem) {
        cardItem.setId(cardItemId);
        CardItem updatedCardItem = cardItemService.updateCardItem(cardItem);
        return new ResponseEntity<>(updatedCardItem, HttpStatus.OK);
    }

    @DeleteMapping("{id}")
    public ResponseEntity<String> deleteCardItem(@PathVariable("id") Long cardItemId) {
        cardItemService.deleteCardItem(cardItemId);
        return new ResponseEntity<>("CardItem successfully deleted!", HttpStatus.OK);
    }
}


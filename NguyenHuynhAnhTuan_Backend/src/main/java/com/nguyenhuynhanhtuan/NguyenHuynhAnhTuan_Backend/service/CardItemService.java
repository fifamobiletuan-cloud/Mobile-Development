package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;

import java.util.List;


import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.CardItem;

public interface CardItemService {
    CardItem createCardItem(CardItem cardItem);
    CardItem getCardItemById(Long cardItemId);
    List<CardItem> getAllCardItems();
    CardItem updateCardItem(CardItem cardItem);
    void deleteCardItem(Long cardItemId);
}


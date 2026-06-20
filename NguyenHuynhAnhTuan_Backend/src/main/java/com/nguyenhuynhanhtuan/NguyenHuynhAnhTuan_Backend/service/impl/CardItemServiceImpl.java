package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.impl;

import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.CardItem;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.CardItemRepository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.CardItemService;

import java.util.List;


@Service
@AllArgsConstructor
public class CardItemServiceImpl implements CardItemService {

    private CardItemRepository cardItemRepository;

    @Override
    public CardItem createCardItem(CardItem cardItem) {
        return cardItemRepository.save(cardItem);
    }

    @Override
    public CardItem getCardItemById(Long cardItemId) {
        return cardItemRepository.findById(cardItemId).orElse(null);
    }

    @Override
    public List<CardItem> getAllCardItems() {
        return cardItemRepository.findAll();
    }

    @Override
    public CardItem updateCardItem(CardItem cardItem) {
        return cardItemRepository.save(cardItem);
    }

    @Override
    public void deleteCardItem(Long cardItemId) {
        cardItemRepository.deleteById(cardItemId);
    }
}


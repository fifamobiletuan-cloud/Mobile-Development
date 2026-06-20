package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;

import java.util.List;


import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Card;

public interface CardService {
    Card createCard(Card card);
    Card getCardById(Long cardId);
    List<Card> getAllCards();
    Card updateCard(Card card);
    void deleteCard(Long cardId);
}


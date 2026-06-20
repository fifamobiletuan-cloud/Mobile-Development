package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.controller;

import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Card;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.CardService;

import java.util.List;


@RestController
@AllArgsConstructor
@RequestMapping("api/cards")
public class CardController {

    private CardService cardService;

    @PostMapping
    public ResponseEntity<Card> createCard(@RequestBody Card card) {
        Card savedCard = cardService.createCard(card);
        return new ResponseEntity<>(savedCard, HttpStatus.CREATED);
    }

    @GetMapping("{id}")
    public ResponseEntity<Card> getCardById(@PathVariable("id") Long cardId) {
        Card card = cardService.getCardById(cardId);
        return new ResponseEntity<>(card, HttpStatus.OK);
    }

    @GetMapping
    public ResponseEntity<List<Card>> getAllCards() {
        List<Card> cards = cardService.getAllCards();
        return new ResponseEntity<>(cards, HttpStatus.OK);
    }

    @PutMapping("{id}")
    public ResponseEntity<Card> updateCard(@PathVariable("id") Long cardId, @RequestBody Card card) {
        card.setId(cardId);
        Card updatedCard = cardService.updateCard(card);
        return new ResponseEntity<>(updatedCard, HttpStatus.OK);
    }

    @DeleteMapping("{id}")
    public ResponseEntity<String> deleteCard(@PathVariable("id") Long cardId) {
        cardService.deleteCard(cardId);
        return new ResponseEntity<>("Card successfully deleted!", HttpStatus.OK);
    }
}


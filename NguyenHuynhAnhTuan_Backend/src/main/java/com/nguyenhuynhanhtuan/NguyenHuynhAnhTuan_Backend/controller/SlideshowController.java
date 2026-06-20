package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.controller;

import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Slideshow;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.SlideshowService;

import java.util.List;


@RestController
@AllArgsConstructor
@RequestMapping("api/slideshows")
public class SlideshowController {

    private SlideshowService slideshowService;

    @PostMapping
    public ResponseEntity<Slideshow> createSlideshow(@RequestBody Slideshow slideshow) {
        Slideshow savedSlideshow = slideshowService.createSlideshow(slideshow);
        return new ResponseEntity<>(savedSlideshow, HttpStatus.CREATED);
    }

    @GetMapping("{id}")
    public ResponseEntity<Slideshow> getSlideshowById(@PathVariable("id") Long slideshowId) {
        Slideshow slideshow = slideshowService.getSlideshowById(slideshowId);
        return new ResponseEntity<>(slideshow, HttpStatus.OK);
    }

    @GetMapping
    public ResponseEntity<List<Slideshow>> getAllSlideshows() {
        List<Slideshow> slideshows = slideshowService.getAllSlideshows();
        return new ResponseEntity<>(slideshows, HttpStatus.OK);
    }

    @PutMapping("{id}")
    public ResponseEntity<Slideshow> updateSlideshow(@PathVariable("id") Long slideshowId, @RequestBody Slideshow slideshow) {
        slideshow.setId(slideshowId);
        Slideshow updatedSlideshow = slideshowService.updateSlideshow(slideshow);
        return new ResponseEntity<>(updatedSlideshow, HttpStatus.OK);
    }

    @DeleteMapping("{id}")
    public ResponseEntity<String> deleteSlideshow(@PathVariable("id") Long slideshowId) {
        slideshowService.deleteSlideshow(slideshowId);
        return new ResponseEntity<>("Slideshow successfully deleted!", HttpStatus.OK);
    }
}


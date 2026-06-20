package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;

import java.util.List;


import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Slideshow;

public interface SlideshowService {
    Slideshow createSlideshow(Slideshow slideshow);
    Slideshow getSlideshowById(Long slideshowId);
    List<Slideshow> getAllSlideshows();
    Slideshow updateSlideshow(Slideshow slideshow);
    void deleteSlideshow(Long slideshowId);
}


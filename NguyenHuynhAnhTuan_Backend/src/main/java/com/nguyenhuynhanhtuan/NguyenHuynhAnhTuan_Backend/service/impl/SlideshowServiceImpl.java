package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.impl;

import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Slideshow;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.SlideshowRepository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.SlideshowService;

import java.util.List;


@Service
@AllArgsConstructor
public class SlideshowServiceImpl implements SlideshowService {

    private SlideshowRepository slideshowRepository;

    @Override
    public Slideshow createSlideshow(Slideshow slideshow) {
        return slideshowRepository.save(slideshow);
    }

    @Override
    public Slideshow getSlideshowById(Long slideshowId) {
        return slideshowRepository.findById(slideshowId).orElse(null);
    }

    @Override
    public List<Slideshow> getAllSlideshows() {
        return slideshowRepository.findAll();
    }

    @Override
    public Slideshow updateSlideshow(Slideshow slideshow) {
        return slideshowRepository.save(slideshow);
    }

    @Override
    public void deleteSlideshow(Long slideshowId) {
        slideshowRepository.deleteById(slideshowId);
    }
}


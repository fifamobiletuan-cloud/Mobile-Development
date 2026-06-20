package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.impl;

import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Gallery;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.GalleryRepository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.GalleryService;

import java.util.List;


@Service
@AllArgsConstructor
public class GalleryServiceImpl implements GalleryService {

    private GalleryRepository galleryRepository;

    @Override
    public Gallery createGallery(Gallery gallery) {
        return galleryRepository.save(gallery);
    }

    @Override
    public Gallery getGalleryById(Long galleryId) {
        return galleryRepository.findById(galleryId).orElse(null);
    }

    @Override
    public List<Gallery> getAllGallerys() {
        return galleryRepository.findAll();
    }

    @Override
    public Gallery updateGallery(Gallery gallery) {
        return galleryRepository.save(gallery);
    }

    @Override
    public void deleteGallery(Long galleryId) {
        galleryRepository.deleteById(galleryId);
    }
}


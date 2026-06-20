package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;

import java.util.List;


import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Gallery;

public interface GalleryService {
    Gallery createGallery(Gallery gallery);
    Gallery getGalleryById(Long galleryId);
    List<Gallery> getAllGallerys();
    Gallery updateGallery(Gallery gallery);
    void deleteGallery(Long galleryId);
}


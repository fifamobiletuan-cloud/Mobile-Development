package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.controller;

import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Gallery;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.GalleryService;

import java.util.List;


@RestController
@AllArgsConstructor
@RequestMapping("api/gallerys")
public class GalleryController {

    private GalleryService galleryService;

    @PostMapping
    public ResponseEntity<Gallery> createGallery(@RequestBody Gallery gallery) {
        Gallery savedGallery = galleryService.createGallery(gallery);
        return new ResponseEntity<>(savedGallery, HttpStatus.CREATED);
    }

    @GetMapping("{id}")
    public ResponseEntity<Gallery> getGalleryById(@PathVariable("id") Long galleryId) {
        Gallery gallery = galleryService.getGalleryById(galleryId);
        return new ResponseEntity<>(gallery, HttpStatus.OK);
    }

    @GetMapping
    public ResponseEntity<List<Gallery>> getAllGallerys() {
        List<Gallery> gallerys = galleryService.getAllGallerys();
        return new ResponseEntity<>(gallerys, HttpStatus.OK);
    }

    @PutMapping("{id}")
    public ResponseEntity<Gallery> updateGallery(@PathVariable("id") Long galleryId, @RequestBody Gallery gallery) {
        gallery.setId(galleryId);
        Gallery updatedGallery = galleryService.updateGallery(gallery);
        return new ResponseEntity<>(updatedGallery, HttpStatus.OK);
    }

    @DeleteMapping("{id}")
    public ResponseEntity<String> deleteGallery(@PathVariable("id") Long galleryId) {
        galleryService.deleteGallery(galleryId);
        return new ResponseEntity<>("Gallery successfully deleted!", HttpStatus.OK);
    }
}


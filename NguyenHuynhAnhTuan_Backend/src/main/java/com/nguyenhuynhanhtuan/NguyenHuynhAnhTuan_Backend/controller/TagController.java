package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.controller;

import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Tag;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.TagService;

import java.util.List;


@RestController
@AllArgsConstructor
@RequestMapping("api/tags")
public class TagController {

    private TagService tagService;

    @PostMapping
    public ResponseEntity<Tag> createTag(@RequestBody Tag tag) {
        Tag savedTag = tagService.createTag(tag);
        return new ResponseEntity<>(savedTag, HttpStatus.CREATED);
    }

    @GetMapping("{id}")
    public ResponseEntity<Tag> getTagById(@PathVariable("id") Long tagId) {
        Tag tag = tagService.getTagById(tagId);
        return new ResponseEntity<>(tag, HttpStatus.OK);
    }

    @GetMapping
    public ResponseEntity<List<Tag>> getAllTags() {
        List<Tag> tags = tagService.getAllTags();
        return new ResponseEntity<>(tags, HttpStatus.OK);
    }

    @PutMapping("{id}")
    public ResponseEntity<Tag> updateTag(@PathVariable("id") Long tagId, @RequestBody Tag tag) {
        tag.setId(tagId);
        Tag updatedTag = tagService.updateTag(tag);
        return new ResponseEntity<>(updatedTag, HttpStatus.OK);
    }

    @DeleteMapping("{id}")
    public ResponseEntity<String> deleteTag(@PathVariable("id") Long tagId) {
        tagService.deleteTag(tagId);
        return new ResponseEntity<>("Tag successfully deleted!", HttpStatus.OK);
    }
}


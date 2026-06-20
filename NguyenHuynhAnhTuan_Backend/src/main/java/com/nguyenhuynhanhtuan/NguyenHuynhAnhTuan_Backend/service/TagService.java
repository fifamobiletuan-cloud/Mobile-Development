package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;

import java.util.List;


import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Tag;

public interface TagService {
    Tag createTag(Tag tag);
    Tag getTagById(Long tagId);
    List<Tag> getAllTags();
    Tag updateTag(Tag tag);
    void deleteTag(Long tagId);
}


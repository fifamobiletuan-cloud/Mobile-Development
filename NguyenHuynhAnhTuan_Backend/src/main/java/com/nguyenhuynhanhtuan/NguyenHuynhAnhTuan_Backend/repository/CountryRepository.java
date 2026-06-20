package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Country;



public interface CountryRepository extends JpaRepository<Country, Integer> {
}


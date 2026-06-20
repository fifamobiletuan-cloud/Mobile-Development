package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service;

import java.util.List;


import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Country;

public interface CountryService {
    Country createCountry(Country country);
    Country getCountryById(Integer countryId);
    List<Country> getAllCountrys();
    Country updateCountry(Country country);
    void deleteCountry(Integer countryId);
}


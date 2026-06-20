package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.controller;

import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Country;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.CountryService;

import java.util.List;


@RestController
@AllArgsConstructor
@RequestMapping("api/countrys")
public class CountryController {

    private CountryService countryService;

    @PostMapping
    public ResponseEntity<Country> createCountry(@RequestBody Country country) {
        Country savedCountry = countryService.createCountry(country);
        return new ResponseEntity<>(savedCountry, HttpStatus.CREATED);
    }

    @GetMapping("{id}")
    public ResponseEntity<Country> getCountryById(@PathVariable("id") Integer countryId) {
        Country country = countryService.getCountryById(countryId);
        return new ResponseEntity<>(country, HttpStatus.OK);
    }

    @GetMapping
    public ResponseEntity<List<Country>> getAllCountrys() {
        List<Country> countrys = countryService.getAllCountrys();
        return new ResponseEntity<>(countrys, HttpStatus.OK);
    }

    @PutMapping("{id}")
    public ResponseEntity<Country> updateCountry(@PathVariable("id") Integer countryId, @RequestBody Country country) {
        country.setId(countryId);
        Country updatedCountry = countryService.updateCountry(country);
        return new ResponseEntity<>(updatedCountry, HttpStatus.OK);
    }

    @DeleteMapping("{id}")
    public ResponseEntity<String> deleteCountry(@PathVariable("id") Integer countryId) {
        countryService.deleteCountry(countryId);
        return new ResponseEntity<>("Country successfully deleted!", HttpStatus.OK);
    }
}


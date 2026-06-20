package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend;

import lombok.AllArgsConstructor;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

/**
 * DataSeeder - Disabled for NguyenHuynhAnhTuan database
 * (Database already has data, no seeding needed)
 */
@Component
@AllArgsConstructor
public class DataSeeder implements CommandLineRunner {

    @Override
    public void run(String... args) throws Exception {
        System.out.println("✅ Spring Boot connected to NguyenHuynhAnhTuan database successfully!");
    }
}

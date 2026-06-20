package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;

@Component
public class DatabaseSetupRunner implements CommandLineRunner {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    @Override
    public void run(String... args) throws Exception {
        System.out.println("========== AUTO UPDATING DATABASE SCHEMA ==========");
        try {
            jdbcTemplate.execute("ALTER TABLE orders ADD COLUMN IF NOT EXISTS total_amount NUMERIC(38,2);");
            jdbcTemplate.execute("ALTER TABLE orders ADD COLUMN IF NOT EXISTS promo_code VARCHAR(255);");
            jdbcTemplate.execute("ALTER TABLE orders ADD COLUMN IF NOT EXISTS shipping_address TEXT;");
            jdbcTemplate.execute("ALTER TABLE orders ADD COLUMN IF NOT EXISTS payment_method VARCHAR(255);");
            jdbcTemplate.execute("ALTER TABLE orders ADD COLUMN IF NOT EXISTS delivery_method VARCHAR(255);");
            
            jdbcTemplate.execute("ALTER TABLE order_items ADD COLUMN IF NOT EXISTS size VARCHAR(255);");
            jdbcTemplate.execute("ALTER TABLE order_items ADD COLUMN IF NOT EXISTS color VARCHAR(255);");
            
            System.out.println("========== SCHEMA UPDATE SUCCESSFUL ==========");
        } catch (Exception e) {
            System.out.println("========== SCHEMA UPDATE FAILED ==========");
            e.printStackTrace();
        }
    }
}

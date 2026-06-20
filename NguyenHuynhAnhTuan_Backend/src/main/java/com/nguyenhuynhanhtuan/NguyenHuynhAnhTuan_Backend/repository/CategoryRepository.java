package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Category;

import java.util.List;
import java.util.UUID;

@Repository
public interface CategoryRepository extends JpaRepository<Category, UUID> {

    List<Category> findByActiveTrueOrderByCategoryNameAsc();

    @Query(value = """
        SELECT c.id, c.category_name, c.category_description,
               c.icon, c.image, c.active,
               c.created_at, c.updated_at, c.placeholder,
               COUNT(pc.product_id) AS product_count
        FROM categories c
        LEFT JOIN product_categories pc ON pc.category_id = c.id
        WHERE c.active = TRUE
        GROUP BY c.id
        ORDER BY c.category_name
        """, nativeQuery = true)
    List<Object[]> findAllActiveWithProductCount();
}

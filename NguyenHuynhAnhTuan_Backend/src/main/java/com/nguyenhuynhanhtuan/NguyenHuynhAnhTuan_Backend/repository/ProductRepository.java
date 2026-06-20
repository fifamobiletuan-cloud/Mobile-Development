package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Product;

import java.util.List;
import java.util.UUID;

@Repository
public interface ProductRepository extends JpaRepository<Product, UUID> {

    List<Product> findByPublishedTrueOrderByUpdatedAtDesc();

    @Query(value = """
        SELECT DISTINCT p.* FROM products p
        JOIN product_tags pt ON pt.product_id = p.id
        JOIN tags t ON t.id = pt.tag_id AND t.tag_name = 'new'
        WHERE p.published = TRUE
        ORDER BY p.updated_at DESC
        """, nativeQuery = true)
    List<Product> findNewProducts();

    @Query(value = """
        SELECT DISTINCT p.* FROM products p
        JOIN product_tags pt ON pt.product_id = p.id
        JOIN tags t ON t.id = pt.tag_id AND t.tag_name = 'sale'
        WHERE p.published = TRUE
        ORDER BY p.updated_at DESC
        """, nativeQuery = true)
    List<Product> findSaleProducts();

    @Query(value = """
        SELECT DISTINCT p.* FROM products p
        JOIN product_categories pcat ON pcat.product_id = p.id
        JOIN categories c ON c.id = pcat.category_id
        WHERE LOWER(c.category_name) = LOWER(:name) AND p.published = TRUE
        ORDER BY p.updated_at DESC
        """, nativeQuery = true)
    List<Product> findByCategoryName(@Param("name") String name);

    @Query(value = """
        SELECT DISTINCT p.* FROM products p
        JOIN product_categories pcat ON pcat.product_id = p.id
        WHERE pcat.category_id = CAST(:categoryId AS uuid) AND p.published = TRUE
        ORDER BY p.updated_at DESC
        """, nativeQuery = true)
    List<Product> findByCategoryId(@Param("categoryId") String categoryId);

    @Query(value = """
        SELECT pt.product_id::text FROM product_tags pt
        JOIN tags t ON t.id = pt.tag_id AND t.tag_name = 'new'
        """, nativeQuery = true)
    List<String> findAllProductIdsWithTagNew();

    @Query(value = """
        SELECT pt.product_id::text FROM product_tags pt
        JOIN tags t ON t.id = pt.tag_id AND t.tag_name = 'sale'
        """, nativeQuery = true)
    List<String> findAllProductIdsWithTagSale();

    @Query(value = """
        SELECT COUNT(*) > 0 FROM product_tags pt
        JOIN tags t ON t.id = pt.tag_id
        WHERE pt.product_id = CAST(:productId AS uuid) AND t.tag_name = :tagName
        """, nativeQuery = true)
    boolean hasTag(@Param("productId") String productId, @Param("tagName") String tagName);

    @Modifying
    @org.springframework.transaction.annotation.Transactional
    @Query(value = "UPDATE products SET updated_at = NOW() WHERE id = CAST(:productId AS uuid)",
           nativeQuery = true)
    void touchProduct(@Param("productId") String productId);
}

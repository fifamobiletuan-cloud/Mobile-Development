package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.ProductTag;

import java.util.List;

@Repository
public interface ProductTagRepository extends JpaRepository<ProductTag, Long> {

    @Modifying
    @Transactional
    @Query(value = """
        DELETE FROM product_tags pt
        USING tags t
        WHERE pt.tag_id = t.id
          AND pt.product_id = CAST(:productId AS uuid)
          AND t.tag_name = :tagName
        """, nativeQuery = true)
    int deleteByProductIdAndTagName(@Param("productId") String productId,
                                    @Param("tagName") String tagName);

    @Modifying
    @Transactional
    @Query(value = """
        INSERT INTO product_tags (product_id, tag_id, createdat, updatedat)
        SELECT CAST(:productId AS uuid), t.id, NOW(), NOW()
        FROM tags t
        WHERE t.tag_name = :tagName
          AND NOT EXISTS (
            SELECT 1 FROM product_tags pt2
            WHERE pt2.product_id = CAST(:productId AS uuid)
              AND pt2.tag_id = t.id
          )
        """, nativeQuery = true)
    int addTagToProduct(@Param("productId") String productId,
                        @Param("tagName") String tagName);

    @Query(value = """
        SELECT t.tag_name FROM tags t
        JOIN product_tags pt ON pt.tag_id = t.id
        WHERE pt.product_id = CAST(:productId AS uuid)
        """, nativeQuery = true)
    List<String> findTagNamesByProductId(@Param("productId") String productId);
}

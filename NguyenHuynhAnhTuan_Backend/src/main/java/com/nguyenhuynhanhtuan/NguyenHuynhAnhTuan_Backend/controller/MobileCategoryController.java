package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.controller;


import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Product;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.CategoryRepository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.ProductRepository;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.math.BigDecimal;
import java.util.*;

/**
 * Controller cung cấp các endpoint /categories tương thích Flutter
 */
@RestController
@CrossOrigin(origins = "*")
public class MobileCategoryController {

    private final CategoryRepository categoryRepository;
    private final ProductRepository  productRepository;

    public MobileCategoryController(CategoryRepository categoryRepository,
                                     ProductRepository productRepository) {
        this.categoryRepository = categoryRepository;
        this.productRepository  = productRepository;
    }

    @GetMapping("/categories")
    public ResponseEntity<Map<String, Object>> getAllCategories() {
        Map<String, Object> response = new HashMap<>();
        try {
            List<Object[]> rows = categoryRepository.findAllActiveWithProductCount();
            List<Map<String, Object>> categories = new ArrayList<>();

            for (Object[] row : rows) {
                Map<String, Object> cat = new HashMap<>();
                cat.put("id",                   row[0] != null ? row[0].toString() : null);
                cat.put("category_name",        row[1]);
                cat.put("category_description", row[2]);
                cat.put("icon",                 row[3]);
                cat.put("image",                row[4]);
                cat.put("active",               row[5]);
                cat.put("created_at",           row[6]);
                cat.put("updated_at",           row[7]);
                cat.put("product_count",        row[9]);
                categories.add(cat);
            }

            response.put("success", true);
            response.put("categories", categories);
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }

    @GetMapping("/categories/{id}/products")
    public ResponseEntity<Map<String, Object>> getProductsByCategory(
            @PathVariable String id,
            @RequestParam(defaultValue = "newest") String sort) {

        Map<String, Object> response = new HashMap<>();
        try {
            List<Product> products = productRepository.findByCategoryId(id);

            Comparator<Product> comparator = switch (sort) {
                case "price_asc"  -> Comparator.comparing(p -> p.getSalePrice() != null ? p.getSalePrice() : java.math.BigDecimal.ZERO);
                case "price_desc" -> Comparator.comparing((Product p) -> p.getSalePrice() != null ? p.getSalePrice() : java.math.BigDecimal.ZERO).reversed();
                case "rating"     -> Comparator.comparing((Product p) -> p.getRating() != null ? p.getRating() : 0.0, Comparator.reverseOrder());
                default           -> Comparator.comparing(Product::getUpdatedAt, Comparator.nullsLast(Comparator.reverseOrder()));
            };
            products.sort(comparator);

            Set<String> newIds  = new HashSet<>(productRepository.findAllProductIdsWithTagNew());
            Set<String> saleIds = new HashSet<>(productRepository.findAllProductIdsWithTagSale());

            List<Product> dtos = products.stream().map(p -> { String pid = p.getId().toString(); p.setNew(newIds.contains(pid)); p.setSale(saleIds.contains(pid)); return p; }).toList();

            response.put("success", true);
            response.put("products", dtos);
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }
}

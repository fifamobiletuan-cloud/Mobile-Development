package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.controller;


import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Product;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.ProductRepository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.ProductTagRepository;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.*;

/**
 * Controller cung cáº¥p cÃ¡c endpoint tÆ°Æ¡ng thÃ­ch vá»›i Flutter app.
 * ÄÃ£ tá»‘i Æ°u: thay N+1 queries báº±ng 2 batch queries cho tag lookup.
 */
@RestController
@CrossOrigin(origins = "*")
public class MobileProductController {

    private final ProductRepository productRepository;
    private final ProductTagRepository productTagRepository;

    public MobileProductController(ProductRepository productRepository,
                                    ProductTagRepository productTagRepository) {
        this.productRepository    = productRepository;
        this.productTagRepository = productTagRepository;
    }

    @GetMapping("/products")
    public ResponseEntity<Map<String, Object>> getAllProducts() {
        Map<String, Object> response = new HashMap<>();
        try {
            List<Product> products = productRepository.findByPublishedTrueOrderByUpdatedAtDesc();
            Set<String> newIds  = new HashSet<>(productRepository.findAllProductIdsWithTagNew());
            Set<String> saleIds = new HashSet<>(productRepository.findAllProductIdsWithTagSale());
            List<Product> dtos = buildEntities(products, newIds, saleIds);
            response.put("success", true);
            response.put("products", dtos);
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }

    @GetMapping("/products/new")
    public ResponseEntity<Map<String, Object>> getNewProducts() {
        Map<String, Object> response = new HashMap<>();
        try {
            List<Product> products = productRepository.findNewProducts();
            Set<String> saleIds = new HashSet<>(productRepository.findAllProductIdsWithTagSale());
            List<Product> dtos = products.stream().map(p -> { p.setNew(true); p.setSale(saleIds.contains(p.getId().toString())); return p; }).toList();
            response.put("success", true);
            response.put("products", dtos);
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }

    @GetMapping("/products/sale")
    public ResponseEntity<Map<String, Object>> getSaleProducts() {
        Map<String, Object> response = new HashMap<>();
        try {
            List<Product> products = productRepository.findSaleProducts();
            Set<String> newIds = new HashSet<>(productRepository.findAllProductIdsWithTagNew());
            List<Product> dtos = products.stream().map(p -> { p.setNew(newIds.contains(p.getId().toString())); p.setSale(true); return p; }).toList();
            response.put("success", true);
            response.put("products", dtos);
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }

    @GetMapping("/products/category/{name}")
    public ResponseEntity<Map<String, Object>> getProductsByCategory(@PathVariable String name) {
        Map<String, Object> response = new HashMap<>();
        try {
            List<Product> products = productRepository.findByCategoryName(name);
            Set<String> newIds  = new HashSet<>(productRepository.findAllProductIdsWithTagNew());
            Set<String> saleIds = new HashSet<>(productRepository.findAllProductIdsWithTagSale());
            List<Product> dtos = buildEntities(products, newIds, saleIds);
            response.put("success", true);
            response.put("products", dtos);
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }

    @GetMapping("/products/{id}")
    public ResponseEntity<Map<String, Object>> getProductById(@PathVariable UUID id) {
        Map<String, Object> response = new HashMap<>();
        try {
            Optional<Product> productOpt = productRepository.findById(id);
            if (productOpt.isEmpty()) {
                response.put("success", false);
                response.put("message", "KhÃ´ng tÃ¬m tháº¥y sáº£n pháº©m");
                return ResponseEntity.status(HttpStatus.NOT_FOUND).body(response);
            }
            Product p = productOpt.get();
            String pid = id.toString();
            p.setNew(productRepository.hasTag(pid, "new")); p.setSale(productRepository.hasTag(pid, "sale"));
            response.put("success", true);
            response.put("product", p);
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }

    @PostMapping("/products")
    public ResponseEntity<Map<String, Object>> createProduct(@RequestBody Product product) {
        Map<String, Object> response = new HashMap<>();
        try {
            Product saved = productRepository.save(product);
            response.put("success", true);
            response.put("product", saved);
            return ResponseEntity.status(HttpStatus.CREATED).body(response);
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }

    @PutMapping("/products/{id}")
    public ResponseEntity<Map<String, Object>> updateProduct(@PathVariable UUID id,
                                                              @RequestBody Product product) {
        Map<String, Object> response = new HashMap<>();
        try {
            if (!productRepository.existsById(id)) {
                response.put("success", false);
                response.put("message", "KhÃ´ng tÃ¬m tháº¥y sáº£n pháº©m");
                return ResponseEntity.status(HttpStatus.NOT_FOUND).body(response);
            }
            product.setId(id);
            productRepository.save(product);
            response.put("success", true);
            response.put("message", "Cáº­p nháº­t thÃ nh cÃ´ng");
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }

    @PutMapping("/products/{id}/tag")
    public ResponseEntity<Map<String, Object>> updateProductTag(
            @PathVariable UUID id,
            @RequestBody Map<String, String> body) {

        Map<String, Object> response = new HashMap<>();
        try {
            String toTag = body.get("to"); // tag muá»‘n chuyá»ƒn sang ("new" hoáº·c "sale")

            if (toTag == null || toTag.isBlank()) {
                response.put("success", false);
                response.put("message", "Thiáº¿u trÆ°á»ng 'to'. GiÃ¡ trá»‹ há»£p lá»‡: \"new\" hoáº·c \"sale\"");
                return ResponseEntity.badRequest().body(response);
            }

            if (!toTag.equals("new") && !toTag.equals("sale")) {
                response.put("success", false);
                response.put("message", "GiÃ¡ trá»‹ 'to' khÃ´ng há»£p lá»‡. Chá»‰ cháº¥p nháº­n: \"new\" hoáº·c \"sale\"");
                return ResponseEntity.badRequest().body(response);
            }

            if (!productRepository.existsById(id)) {
                response.put("success", false);
                response.put("message", "KhÃ´ng tÃ¬m tháº¥y sáº£n pháº©m");
                return ResponseEntity.status(HttpStatus.NOT_FOUND).body(response);
            }

            String pid = id.toString();

            productTagRepository.deleteByProductIdAndTagName(pid, "new");
            productTagRepository.deleteByProductIdAndTagName(pid, "sale");

            productTagRepository.addTagToProduct(pid, toTag);

            productRepository.touchProduct(pid);

            List<String> currentTags = productTagRepository.findTagNamesByProductId(pid);

            response.put("success", true);
            response.put("message", "ÄÃ£ chuyá»ƒn sáº£n pháº©m sang tag \"" + toTag + "\" thÃ nh cÃ´ng");
            response.put("product_id", pid);
            response.put("tags", currentTags);
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }

    @DeleteMapping("/products/{id}")
    public ResponseEntity<Map<String, Object>> deleteProduct(@PathVariable UUID id) {
        Map<String, Object> response = new HashMap<>();
        try {
            productRepository.deleteById(id);
            response.put("success", true);
            response.put("message", "Đã xóa sản phẩm");
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }



    @GetMapping("/api/products/ai-search")
    public ResponseEntity<Map<String, Object>> aiSearch(
            @org.springframework.web.bind.annotation.RequestParam(required = false, defaultValue = "") String category,
            @org.springframework.web.bind.annotation.RequestParam(required = false, defaultValue = "") String color) {
        
        Map<String, Object> response = new HashMap<>();
        try {
            String dbCategory = category;
            String cat = category.toLowerCase();
            
            if (cat.contains("sunglass") || cat.contains("glass")) dbCategory = "Sunglasses";
            else if (cat.contains("backpack")) dbCategory = "Backpacks";
            else if (cat.contains("wallet")) dbCategory = "Wallets";
            else if (cat.contains("watch")) dbCategory = "Watches";
            else if (cat.contains("bag")) dbCategory = "Bags";
            else if (cat.contains("shoe")) dbCategory = "Shoes";
            else if (cat.contains("shirt") || cat.contains("dress") || cat.contains("pant") || cat.contains("clothe")) dbCategory = "Clothes";

            List<Product> matched = productRepository.findByCategoryName(dbCategory);

            if (matched.isEmpty() && !cat.isEmpty()) {
                List<Product> all = productRepository.findAll();
                matched = all.stream()
                             .filter(p -> p.getProductName() != null && p.getProductName().toLowerCase().contains(cat))
                             .toList();
            }

            Set<String> newIds = new HashSet<>(productRepository.findAllProductIdsWithTagNew());
            Set<String> saleIds = new HashSet<>(productRepository.findAllProductIdsWithTagSale());

            response.put("success", true);
            response.put("products", buildEntities(matched, newIds, saleIds));
            response.put("detected_category", dbCategory);
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }

    private List<Product> buildEntities(List<Product> products, Set<String> newIds, Set<String> saleIds) { return products.stream().map(p -> { String pid = p.getId().toString(); p.setNew(newIds.contains(pid)); p.setSale(saleIds.contains(pid)); return p; }).toList(); }
}

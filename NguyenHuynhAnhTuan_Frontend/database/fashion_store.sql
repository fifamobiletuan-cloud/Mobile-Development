-- ============================================
-- Fashion Store App - PostgreSQL Database
-- Dùng để import vào pgAdmin 4
-- ============================================

-- Tạo database (chạy câu này trước trong pgAdmin)
-- CREATE DATABASE fashion_store;

-- Kết nối vào database fashion_store rồi chạy các câu dưới đây:

-- ============================================
-- 1. BẢNG USERS (Người dùng)
-- ============================================
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    avatar_url TEXT,
    phone VARCHAR(20),
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- 2. BẢNG CATEGORIES (Danh mục)
-- ============================================
CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    image_url TEXT,
    parent_id INTEGER REFERENCES categories(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- 3. BẢNG BRANDS (Thương hiệu)
-- ============================================
CREATE TABLE brands (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    logo_url TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- 4. BẢNG PRODUCTS (Sản phẩm)
-- ============================================
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    brand_id INTEGER REFERENCES brands(id),
    category_id INTEGER REFERENCES categories(id),
    price DECIMAL(10,2) NOT NULL,
    original_price DECIMAL(10,2),
    rating DECIMAL(2,1) DEFAULT 0,
    review_count INTEGER DEFAULT 0,
    image_url TEXT NOT NULL,
    description TEXT,
    is_new BOOLEAN DEFAULT FALSE,
    discount_percent INTEGER,
    stock_quantity INTEGER DEFAULT 100,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- 5. BẢNG PRODUCT_SIZES (Kích thước sản phẩm)
-- ============================================
CREATE TABLE product_sizes (
    id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(id) ON DELETE CASCADE,
    size VARCHAR(10) NOT NULL,
    stock INTEGER DEFAULT 10,
    UNIQUE(product_id, size)
);

-- ============================================
-- 6. BẢNG PRODUCT_COLORS (Màu sắc sản phẩm)
-- ============================================
CREATE TABLE product_colors (
    id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(id) ON DELETE CASCADE,
    color VARCHAR(50) NOT NULL,
    color_code VARCHAR(7),
    UNIQUE(product_id, color)
);

-- ============================================
-- 7. BẢNG PRODUCT_IMAGES (Ảnh sản phẩm)
-- ============================================
CREATE TABLE product_images (
    id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(id) ON DELETE CASCADE,
    image_url TEXT NOT NULL,
    is_primary BOOLEAN DEFAULT FALSE,
    sort_order INTEGER DEFAULT 0
);

-- ============================================
-- 8. BẢNG FAVORITES (Yêu thích)
-- ============================================
CREATE TABLE favorites (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(id) ON DELETE CASCADE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(user_id, product_id)
);

-- ============================================
-- 9. BẢNG CART_ITEMS (Giỏ hàng)
-- ============================================
CREATE TABLE cart_items (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(id) ON DELETE CASCADE,
    quantity INTEGER DEFAULT 1,
    selected_size VARCHAR(10),
    selected_color VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- 10. BẢNG ORDERS (Đơn hàng)
-- ============================================
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    order_number VARCHAR(20) UNIQUE NOT NULL,
    tracking_number VARCHAR(50),
    total_amount DECIMAL(10,2) NOT NULL,
    shipping_fee DECIMAL(10,2) DEFAULT 0,
    discount_amount DECIMAL(10,2) DEFAULT 0,
    status VARCHAR(20) DEFAULT 'Processing',
    shipping_address TEXT,
    payment_method VARCHAR(50),
    note TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- 11. BẢNG ORDER_ITEMS (Chi tiết đơn hàng)
-- ============================================
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(id),
    quantity INTEGER NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    selected_size VARCHAR(10),
    selected_color VARCHAR(50)
);

-- ============================================
-- 12. BẢNG REVIEWS (Đánh giá)
-- ============================================
CREATE TABLE reviews (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    product_id INTEGER REFERENCES products(id),
    rating INTEGER CHECK (rating >= 1 AND rating <= 5),
    comment TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- 13. BẢNG REVIEW_PHOTOS (Ảnh đánh giá)
-- ============================================
CREATE TABLE review_photos (
    id SERIAL PRIMARY KEY,
    review_id INTEGER REFERENCES reviews(id) ON DELETE CASCADE,
    image_url TEXT NOT NULL
);

-- ============================================
-- 14. BẢNG COUPONS (Mã giảm giá)
-- ============================================
CREATE TABLE coupons (
    id SERIAL PRIMARY KEY,
    code VARCHAR(20) UNIQUE NOT NULL,
    discount_percent INTEGER,
    discount_amount DECIMAL(10,2),
    min_order_amount DECIMAL(10,2) DEFAULT 0,
    max_uses INTEGER,
    used_count INTEGER DEFAULT 0,
    expiry_date TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- DỮ LIỆU MẪU (SAMPLE DATA)
-- ============================================

-- Brands
INSERT INTO brands (name) VALUES
('Dorothy Perkins'),
('Silky'),
('Mango'),
('LOST PIN'),
('H&M'),
('Lime'),
('Afternes'),
('adidas'),
('adidas Originals'),
('Blend'),
('Boutique Moschino'),
('Champion'),
('Diesel'),
('Jack & Jones'),
('Naf Naf'),
('Red Valentino'),
('s.Oliver');

-- Categories
INSERT INTO categories (name) VALUES
('Tops'),
('Shirts & Blouses'),
('Cardigans & Sweaters'),
('Knitwear'),
('Blazers'),
('Outerwear'),
('Pants'),
('Jeans'),
('Shorts'),
('Skirts'),
('Dresses');

-- Users
INSERT INTO users (name, email, password) VALUES
('Mr. Muffin', 'muffin.sweet@gmail.com', 'hashed_password_123'),
('Helene Moore', 'helene.moore@gmail.com', 'hashed_password_456'),
('Kim Shine', 'kim.shine@gmail.com', 'hashed_password_789'),
('Matilda Brown', 'matilda.brown@gmail.com', 'hashed_password_abc');

-- Products
INSERT INTO products (name, brand_id, category_id, price, original_price, rating, review_count, image_url, is_new, discount_percent) VALUES
('Evening Dress', 1, 11, 12.00, 15.00, 4.5, 9, 'https://images.unsplash.com/photo-1539008835657-9e8e9680c956?w=400', FALSE, 20),
('Sport Dress', 2, 11, 19.00, 22.00, 4.5, 10, 'https://images.unsplash.com/photo-1515372039744-b8f02a3ae446?w=400', FALSE, 15),
('Pullover', 3, 3, 51.00, NULL, 4.0, 3, 'https://images.unsplash.com/photo-1576566588028-4147f3842f27?w=400', FALSE, NULL),
('Blouse', 1, 2, 34.00, NULL, 2.0, 9, 'https://images.unsplash.com/photo-1564257631407-4deb1f99d992?w=400', FALSE, NULL),
('T-Shirt', 4, 1, 12.00, NULL, 5.0, 10, 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400', TRUE, NULL),
('Short Dress', 5, 11, 19.99, NULL, 4.5, 22, 'https://images.unsplash.com/photo-1562572159-4efd90232f22?w=400', FALSE, NULL),
('T-Shirt SPANISH', 3, 1, 9.00, 21.00, 4.5, 3, 'https://images.unsplash.com/photo-1503341455253-b2e723bb3dbb?w=400', TRUE, 20),
('Longsleeve Violeta', 3, 1, 46.00, NULL, 0, 0, 'https://images.unsplash.com/photo-1434389677669-e08b4cac3105?w=400', TRUE, NULL),
('Shirt', 6, 2, 32.00, 55.00, 5.0, 10, 'https://images.unsplash.com/photo-1509631179647-0177331693ae?w=400', FALSE, 30),
('T-Shirt', 7, 1, 39.00, 55.00, 0, 0, 'https://images.unsplash.com/photo-1583743814966-8936f5b7be1a?w=400', FALSE, 30);

-- Product Sizes
INSERT INTO product_sizes (product_id, size) VALUES
(1, 'XS'), (1, 'S'), (1, 'M'), (1, 'L'), (1, 'XL'),
(2, 'XS'), (2, 'S'), (2, 'M'), (2, 'L'), (2, 'XL'),
(3, 'XS'), (3, 'S'), (3, 'M'), (3, 'L'), (3, 'XL'),
(4, 'XS'), (4, 'S'), (4, 'M'), (4, 'L'), (4, 'XL'),
(5, 'XS'), (5, 'S'), (5, 'M'), (5, 'L'), (5, 'XL'),
(6, 'XS'), (6, 'S'), (6, 'M'), (6, 'L'), (6, 'XL'),
(7, 'XS'), (7, 'S'), (7, 'M'), (7, 'L'), (7, 'XL'),
(8, 'XS'), (8, 'S'), (8, 'M'), (8, 'L'), (8, 'XL'),
(9, 'XS'), (9, 'S'), (9, 'M'), (9, 'L'), (9, 'XL'),
(10, 'XS'), (10, 'S'), (10, 'M'), (10, 'L'), (10, 'XL');

-- Product Colors
INSERT INTO product_colors (product_id, color) VALUES
(1, 'Black'), (1, 'White'), (1, 'Red'),
(2, 'Black'), (2, 'White'), (2, 'Red'),
(3, 'Black'), (3, 'White'), (3, 'Red'),
(4, 'Black'), (4, 'White'), (4, 'Red'),
(5, 'Black'), (5, 'White'), (5, 'Red'),
(6, 'Black'), (6, 'White'), (6, 'Red'),
(7, 'Black'), (7, 'White'), (7, 'Red'),
(8, 'Black'), (8, 'White'), (8, 'Red'),
(9, 'Black'), (9, 'White'), (9, 'Red'),
(10, 'Black'), (10, 'White'), (10, 'Red');

-- Reviews
INSERT INTO reviews (user_id, product_id, rating, comment) VALUES
(2, 1, 4, 'The dress is great! Very classy and comfortable. It fit perfectly! I''m 5''7" and 130 pounds. I am a 34B chest. This dress would be too long for those who are shorter but could be hemmed.'),
(3, 1, 2, 'I loved this dress so much as soon as I tried it on I knew I had to buy it in another color. I am 5''3 about 155lbs and I carry all my weight in my upper body.'),
(4, 1, 4, 'I loved this dress so much as soon as I tried it on I knew I had to buy it in another color.');

-- Review Photos
INSERT INTO review_photos (review_id, image_url) VALUES
(2, 'https://images.unsplash.com/photo-1539008835657-9e8e9680c956?w=200'),
(2, 'https://images.unsplash.com/photo-1515372039744-b8f02a3ae446?w=200');

-- Orders
INSERT INTO orders (user_id, order_number, tracking_number, total_amount, status, shipping_address, payment_method) VALUES
(1, '1947034', 'IW3475453455', 112.00, 'Delivered', '123 Fashion Street, Ho Chi Minh City', 'Credit Card'),
(1, '1947035', 'IW3475453456', 112.00, 'Processing', '123 Fashion Street, Ho Chi Minh City', 'Credit Card'),
(2, '1947036', 'IW3475453457', 75.00, 'Delivered', '456 Style Avenue, Ha Noi', 'PayPal'),
(3, '1947037', 'IW3475453458', 200.00, 'Shipped', '789 Trend Road, Da Nang', 'Credit Card');

-- Order Items
INSERT INTO order_items (order_id, product_id, quantity, price, selected_size, selected_color) VALUES
(1, 1, 2, 12.00, 'M', 'Black'),
(1, 5, 1, 12.00, 'L', 'White'),
(2, 2, 3, 19.00, 'S', 'Red'),
(3, 3, 1, 51.00, 'M', 'Black'),
(3, 4, 1, 34.00, 'S', 'White'),
(4, 9, 2, 32.00, 'L', 'Black'),
(4, 10, 1, 39.00, 'M', 'Red');

-- Favorites
INSERT INTO favorites (user_id, product_id) VALUES
(1, 1), (1, 3), (1, 5),
(2, 1), (2, 6),
(3, 2), (3, 7), (3, 9);

-- Coupons
INSERT INTO coupons (code, discount_percent, min_order_amount, max_uses, expiry_date) VALUES
('WELCOME10', 10, 50.00, 100, '2026-12-31 23:59:59'),
('SUMMER20', 20, 100.00, 50, '2026-08-31 23:59:59'),
('FREESHIP', NULL, 30.00, 200, '2026-12-31 23:59:59');

-- ============================================
-- INDEXES (Tối ưu truy vấn)
-- ============================================
CREATE INDEX idx_products_brand ON products(brand_id);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_price ON products(price);
CREATE INDEX idx_products_rating ON products(rating);
CREATE INDEX idx_orders_user ON orders(user_id);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_reviews_product ON reviews(product_id);
CREATE INDEX idx_favorites_user ON favorites(user_id);
CREATE INDEX idx_cart_user ON cart_items(user_id);

-- ============================================
-- VIEWS (Tạo view tiện lợi)
-- ============================================

-- View: Sản phẩm đầy đủ thông tin
CREATE VIEW v_products_full AS
SELECT
    p.id,
    p.name,
    b.name AS brand_name,
    c.name AS category_name,
    p.price,
    p.original_price,
    p.rating,
    p.review_count,
    p.image_url,
    p.is_new,
    p.discount_percent,
    p.stock_quantity,
    p.is_active
FROM products p
LEFT JOIN brands b ON p.brand_id = b.id
LEFT JOIN categories c ON p.category_id = c.id;

-- View: Đơn hàng chi tiết
CREATE VIEW v_orders_detail AS
SELECT
    o.id AS order_id,
    o.order_number,
    u.name AS customer_name,
    u.email AS customer_email,
    o.total_amount,
    o.status,
    o.tracking_number,
    o.created_at AS order_date,
    COUNT(oi.id) AS item_count
FROM orders o
JOIN users u ON o.user_id = u.id
LEFT JOIN order_items oi ON o.id = oi.order_id
GROUP BY o.id, u.name, u.email;

-- View: Thống kê sản phẩm bán chạy
CREATE VIEW v_top_products AS
SELECT
    p.id,
    p.name,
    b.name AS brand,
    p.price,
    p.image_url,
    SUM(oi.quantity) AS total_sold,
    p.rating,
    p.review_count
FROM products p
JOIN order_items oi ON p.id = oi.product_id
JOIN brands b ON p.brand_id = b.id
GROUP BY p.id, b.name
ORDER BY total_sold DESC;

-- ============================================
-- FUNCTIONS (Hàm tiện ích)
-- ============================================

-- Function: Tính tổng đơn hàng
CREATE OR REPLACE FUNCTION calculate_order_total(order_id_param INTEGER)
RETURNS DECIMAL(10,2) AS $$
DECLARE
    total DECIMAL(10,2);
BEGIN
    SELECT SUM(quantity * price) INTO total
    FROM order_items
    WHERE order_id = order_id_param;
    RETURN COALESCE(total, 0);
END;
$$ LANGUAGE plpgsql;

-- Function: Cập nhật rating sản phẩm
CREATE OR REPLACE FUNCTION update_product_rating()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE products
    SET
        rating = (SELECT COALESCE(AVG(rating), 0) FROM reviews WHERE product_id = NEW.product_id),
        review_count = (SELECT COUNT(*) FROM reviews WHERE product_id = NEW.product_id)
    WHERE id = NEW.product_id;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger: Tự động cập nhật rating khi có review mới
CREATE TRIGGER trigger_update_rating
AFTER INSERT OR UPDATE OR DELETE ON reviews
FOR EACH ROW
EXECUTE FUNCTION update_product_rating();

-- ============================================
-- HOÀN THÀNH!
-- ============================================
-- Để kết nối Flutter app với PostgreSQL, bạn cần:
-- 1. Backend API (Node.js, Python, hoặc Dart shelf)
-- 2. Hoặc dùng Supabase (PostgreSQL hosted) với package supabase_flutter
-- ============================================

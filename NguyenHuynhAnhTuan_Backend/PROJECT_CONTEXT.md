# DỰ ÁN: Exercise 2.01 - Spring Boot REST API

## 1. Thông tin chung
- **Mục tiêu:** Xây dựng hệ thống REST API hoàn chỉnh cho sơ đồ cơ sở dữ liệu gồm 32 bảng (dựa trên file PDF ERD).
- **Công nghệ sử dụng:** Java 17, Spring Boot 3.x, Spring Data JPA, PostgreSQL, Maven, Lombok.
- **Thư mục gốc:** `a:\moblie\NguyenHuynhAnhTuan_Backend`

## 2. Những việc đã hoàn thành
- **Phân tích dữ liệu:** Đã đọc và trích xuất cấu trúc cơ sở dữ liệu từ file PDF.
- **Tạo mã tự động (Code Generation):** Viết và chạy các script Python (`generate_all.py`, `generate_entities.py`, `generate_detailed_entities.py`, `read_pdf.py`, `generate_code.py`) để tự động sinh code.
- **Cấu trúc Source Code:** Đã sinh tự động thành công tổng cộng **162 file Java** bao gồm các tầng:
  - **Entity:** 32 class đại diện cho 32 bảng dữ liệu.
  - **Repository:** 32 interface kế thừa JpaRepository.
  - **Service:** 32 class chứa logic xử lý CRUD.
  - **Controller:** 32 class REST API (chứa các endpoint GET, POST, PUT, DELETE).
- **Cấu hình (Configuration):** 
  - Đã thiết lập chuỗi kết nối PostgreSQL trong `application.properties`.
  - Khắc phục các lỗi tương thích giữa Java 17 và Lombok trong `pom.xml`.
- **Dữ liệu mẫu (Seeding):** Đã tạo file `DataSeeder.java` để hỗ trợ insert dữ liệu mẫu ban đầu khi ứng dụng khởi chạy.

## 3. Trạng thái hiện tại
- Toàn bộ code đã được đổi package thành `com.danganhtuong.NguyenHuynhAnhTuan_Backend` theo yêu cầu.
- Đang kiểm tra và tùy chỉnh chi tiết một số Controller và logic nghiệp vụ.
- Ứng dụng đã có thể biên dịch và sẵn sàng chạy.

## 4. Hướng dẫn chạy ứng dụng (Run Project)
- **Cách 1 (Nhanh nhất):** Mở file `src/main/java/com/danganhtuong/NguyenHuynhAnhTuan_Backend/Exercise201Application.java`. Nhấn vào chữ **Run** hiển thị ngay trên dòng `public static void main(...)` hoặc nhấn nút Play ở góc trên bên phải màn hình VS Code.
- **Cách 2 (Terminal):** Mở Terminal (Ctrl + `). Chuyển vào đúng thư mục dự án bằng lệnh `cd NguyenHuynhAnhTuan_Backend`. Sau đó gõ `.\mvnw.cmd spring-boot:run` (trên Windows).
- **Kết quả:** Nếu thành công, Spring Boot sẽ kết nối với PostgreSQL và tự động tạo 32 bảng trong database `NguyenHuynhAnhTuan_Backend_db`.

---
*Lưu ý cho AI ở phiên làm việc sau: Khi bắt đầu lại, hãy đọc nội dung file này để nắm lại toàn bộ bối cảnh của dự án trước khi thực hiện các yêu cầu mới của người dùng.*

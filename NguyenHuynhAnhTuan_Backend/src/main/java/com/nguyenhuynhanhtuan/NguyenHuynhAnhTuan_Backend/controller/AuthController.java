package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.controller;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.User;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.UserRepository;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;
import java.util.Optional;

@RestController
@CrossOrigin(origins = "*")
public class AuthController {

    private final UserRepository userRepository;
    private final BCryptPasswordEncoder passwordEncoder;

    public AuthController(UserRepository userRepository) {
        this.userRepository = userRepository;
        this.passwordEncoder = new BCryptPasswordEncoder();
    }

    @PostMapping("/auth/register")
    public ResponseEntity<Map<String, Object>> register(@RequestBody Map<String, String> body) {
        String name     = body.get("name");
        String email    = body.get("email");
        String password = body.get("password");

        Map<String, Object> response = new HashMap<>();

        if (name == null || email == null || password == null ||
            name.isBlank() || email.isBlank() || password.isBlank()) {
            response.put("success", false);
            response.put("message", "Vui lòng điền đầy đủ thông tin");
            return ResponseEntity.badRequest().body(response);
        }

        Optional<User> existing = userRepository.findByEmailAndProvider(email, "local");
        if (existing.isPresent()) {
            response.put("success", false);
            response.put("message", "Email đã được đăng kí");
            return ResponseEntity.badRequest().body(response);
        }

        User user = new User();
        user.setProvider("local");
        user.setProviderId(email);
        user.setName(name);
        user.setEmail(email);
        user.setPassword(passwordEncoder.encode(password));

        User saved = userRepository.save(user);

        response.put("success", true);
        response.put("user", userToMap(saved));
        return ResponseEntity.ok(response);
    }

    @PostMapping("/auth/login")
    public ResponseEntity<Map<String, Object>> login(@RequestBody Map<String, String> body) {
        String email    = body.get("email");
        String password = body.get("password");

        Map<String, Object> response = new HashMap<>();

        if (email == null || password == null || email.isBlank() || password.isBlank()) {
            response.put("success", false);
            response.put("message", "Vui lÃ²ng Ä‘iá»n Ä‘áº§y Ä‘á»§ thÃ´ng tin");
            return ResponseEntity.badRequest().body(response);
        }

        Optional<User> userOpt = userRepository.findByEmailAndProvider(email, "local");
        if (userOpt.isEmpty()) {
            response.put("success", false);
            response.put("message", "Chưa có tài khoản hãy đăng kí");
            return ResponseEntity.badRequest().body(response);
        }

        User user = userOpt.get();
        if (!passwordEncoder.matches(password, user.getPassword())) {
            response.put("success", false);
            response.put("message", "Bạn đã nhập sai tài khoản hoặc mật khẩu");
            return ResponseEntity.badRequest().body(response);
        }

        response.put("success", true);
        response.put("user", userToMap(user));
        return ResponseEntity.ok(response);
    }

    @PostMapping("/auth/reset-password")
    public ResponseEntity<Map<String, Object>> resetPassword(@RequestBody Map<String, String> body) {
        String email = body.get("email");
        String password = body.get("password");

        Map<String, Object> response = new HashMap<>();

        if (email == null || password == null || email.isBlank() || password.isBlank()) {
            response.put("success", false);
            response.put("message", "Vui lòng điền đầy đủ thông tin");
            return ResponseEntity.badRequest().body(response);
        }

        Optional<User> userOpt = userRepository.findByEmailAndProvider(email, "local");
        if (userOpt.isEmpty()) {
            response.put("success", false);
            response.put("message", "Email không tồn tại trong hệ thống");
            return ResponseEntity.badRequest().body(response);
        }

        User user = userOpt.get();
        user.setPassword(passwordEncoder.encode(password));
        userRepository.save(user);

        response.put("success", true);
        response.put("message", "Đổi mật khẩu thành công");
        return ResponseEntity.ok(response);
    }

    @PostMapping("/auth/social")
    public ResponseEntity<Map<String, Object>> socialLogin(@RequestBody Map<String, String> body) {
        String provider   = body.get("provider");
        String providerId = body.get("provider_id");
        String name       = body.get("name");
        String email      = body.get("email");
        String avatarUrl  = body.get("avatar_url");

        Map<String, Object> response = new HashMap<>();

        try {
            Optional<User> existingOpt = userRepository.findByProviderId(providerId);

            User user;
            if (existingOpt.isPresent()) {
                user = existingOpt.get();
                user.setName(name);
                user.setEmail(email);
                user.setAvatarUrl(avatarUrl);
            } else {
                user = new User();
                user.setProvider(provider);
                user.setProviderId(providerId);
                user.setName(name);
                user.setEmail(email);
                user.setAvatarUrl(avatarUrl);
            }

            User saved = userRepository.save(user);

            response.put("success", true);
            response.put("user", userToMap(saved));
            return ResponseEntity.ok(response);

        } catch (Exception e) {
            response.put("success", false);
            response.put("message", e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }

    @PostMapping("/auth/check-email")
    public ResponseEntity<Map<String, Object>> checkEmail(@RequestBody Map<String, String> body) {
        String email = body.get("email");
        Map<String, Object> response = new HashMap<>();

        try {
            boolean exists = userRepository.existsByEmail(email);
            response.put("exists", exists);
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }

    @PostMapping("/auth/check-social")
    public ResponseEntity<Map<String, Object>> checkSocial(@RequestBody Map<String, String> body) {
        String provider = body.get("provider");
        String email    = body.get("email");
        Map<String, Object> response = new HashMap<>();

        try {
            boolean exists = userRepository.existsByEmailAndProvider(email, provider);
            response.put("exists", exists);
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }

    @GetMapping("/users")
    public ResponseEntity<Map<String, Object>> getAllUsers() {
        Map<String, Object> response = new HashMap<>();
        try {
            var users = userRepository.findAll();
            response.put("success", true);
            response.put("users", users.stream().map(this::userToMap).toList());
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }

    private Map<String, Object> userToMap(User user) {
        Map<String, Object> map = new HashMap<>();
        map.put("id",          user.getId());
        map.put("provider",    user.getProvider());
        map.put("provider_id", user.getProviderId());
        map.put("name",        user.getName());
        map.put("email",       user.getEmail());
        map.put("avatar_url",  user.getAvatarUrl());
        map.put("created_at",  user.getCreatedAt());
        return map;
    }
}


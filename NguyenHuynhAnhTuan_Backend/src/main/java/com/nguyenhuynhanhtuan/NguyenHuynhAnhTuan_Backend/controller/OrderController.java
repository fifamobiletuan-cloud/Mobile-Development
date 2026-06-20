package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.controller;

import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Order;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.OrderService;

import java.util.List;
import java.util.Map;


@CrossOrigin("*")
@RestController
@AllArgsConstructor
@RequestMapping("api/orders")
public class OrderController {

    private OrderService orderService;

    @PostMapping
    public ResponseEntity<Order> createOrder(@RequestBody Order order) {
        Order savedOrder = orderService.createOrder(order);
        return new ResponseEntity<>(savedOrder, HttpStatus.CREATED);
    }

    @PostMapping("/mobile")
    public ResponseEntity<Map<String, String>> createMobileOrder(@RequestBody Map<String, Object> payload) {
        try {
            orderService.createMobileOrder(payload);
            return new ResponseEntity<>(Map.of("message", "Order successfully created!"), HttpStatus.CREATED);
        } catch (Exception e) {
            e.printStackTrace();
            return new ResponseEntity<>(Map.of("error", e.getMessage() != null ? e.getMessage() : e.toString()), HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    @GetMapping("{id}")
    public ResponseEntity<Order> getOrderById(@PathVariable("id") String orderId) {
        Order order = orderService.getOrderById(orderId);
        return new ResponseEntity<>(order, HttpStatus.OK);
    }

    @GetMapping("/mobile/{email}")
    public ResponseEntity<List<Order>> getMobileOrders(@PathVariable("email") String email) {
        List<Order> orders = orderService.getOrdersByEmail(email);
        return new ResponseEntity<>(orders, HttpStatus.OK);
    }

    @GetMapping
    public ResponseEntity<List<Order>> getAllOrders() {
        List<Order> orders = orderService.getAllOrders();
        return new ResponseEntity<>(orders, HttpStatus.OK);
    }

    @PutMapping("{id}")
    public ResponseEntity<Order> updateOrder(@PathVariable("id") String orderId, @RequestBody Order order) {
        order.setId(orderId);
        Order updatedOrder = orderService.updateOrder(order);
        return new ResponseEntity<>(updatedOrder, HttpStatus.OK);
    }

    @DeleteMapping("{id}")
    public ResponseEntity<String> deleteOrder(@PathVariable("id") String orderId) {
        orderService.deleteOrder(orderId);
        return new ResponseEntity<>("Order successfully deleted!", HttpStatus.OK);
    }

    @DeleteMapping("/clear")
    public ResponseEntity<Map<String, String>> clearAllOrders() {
        orderService.deleteAllOrders();
        return new ResponseEntity<>(Map.of("message", "All orders and items have been cleared!"), HttpStatus.OK);
    }
}


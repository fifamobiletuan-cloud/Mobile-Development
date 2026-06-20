package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.controller;

import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.OrderStatus;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.OrderStatusService;

import java.util.List;


@RestController
@AllArgsConstructor
@RequestMapping("api/orderStatuss")
public class OrderStatusController {

    private OrderStatusService orderStatusService;

    @PostMapping
    public ResponseEntity<OrderStatus> createOrderStatus(@RequestBody OrderStatus orderStatus) {
        OrderStatus savedOrderStatus = orderStatusService.createOrderStatus(orderStatus);
        return new ResponseEntity<>(savedOrderStatus, HttpStatus.CREATED);
    }

    @GetMapping("{id}")
    public ResponseEntity<OrderStatus> getOrderStatusById(@PathVariable("id") Long orderStatusId) {
        OrderStatus orderStatus = orderStatusService.getOrderStatusById(orderStatusId);
        return new ResponseEntity<>(orderStatus, HttpStatus.OK);
    }

    @GetMapping
    public ResponseEntity<List<OrderStatus>> getAllOrderStatuss() {
        List<OrderStatus> orderStatuss = orderStatusService.getAllOrderStatuss();
        return new ResponseEntity<>(orderStatuss, HttpStatus.OK);
    }

    @PutMapping("{id}")
    public ResponseEntity<OrderStatus> updateOrderStatus(@PathVariable("id") Long orderStatusId, @RequestBody OrderStatus orderStatus) {
        orderStatus.setId(orderStatusId);
        OrderStatus updatedOrderStatus = orderStatusService.updateOrderStatus(orderStatus);
        return new ResponseEntity<>(updatedOrderStatus, HttpStatus.OK);
    }

    @DeleteMapping("{id}")
    public ResponseEntity<String> deleteOrderStatus(@PathVariable("id") Long orderStatusId) {
        orderStatusService.deleteOrderStatus(orderStatusId);
        return new ResponseEntity<>("OrderStatus successfully deleted!", HttpStatus.OK);
    }
}


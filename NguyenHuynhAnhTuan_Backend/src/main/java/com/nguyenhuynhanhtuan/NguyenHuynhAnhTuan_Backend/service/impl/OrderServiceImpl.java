package com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.impl;

import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.Order;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.entity.OrderItem;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.OrderItemRepository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.repository.OrderRepository;
import com.nguyenhuynhanhtuan.NguyenHuynhAnhTuan_Backend.service.OrderService;

import java.math.BigDecimal;
import java.util.Date;
import java.util.List;
import java.util.Map;
import java.util.UUID;


@Service
@AllArgsConstructor
public class OrderServiceImpl implements OrderService {

    private OrderRepository orderRepository;
    private OrderItemRepository orderItemRepository;

    @Override
    public Order createOrder(Order order) {
        return orderRepository.save(order);
    }

    @Override
    @Transactional
    public Order createMobileOrder(Map<String, Object> payload) {
        Order order = new Order();
        order.setId(UUID.randomUUID().toString());
        order.setCreatedAt(new Date());

        if (payload.get("customerName") != null) {
            order.setCustomerName(payload.get("customerName").toString());
        }
        if (payload.get("customerEmail") != null) {
            order.setCustomerEmail(payload.get("customerEmail").toString());
        }
        if (payload.get("loginProvider") != null) {
            order.setLoginProvider(payload.get("loginProvider").toString());
        }

        if (payload.get("shippingAddress") instanceof Map) {
            Map<String, Object> addr = (Map<String, Object>) payload.get("shippingAddress");
            if (addr.get("name") != null)    order.setShippingName(addr.get("name").toString());
            if (addr.get("address") != null) order.setShippingAddress(addr.get("address").toString());
            if (addr.get("city") != null)    order.setShippingCity(addr.get("city").toString());
            if (addr.get("region") != null)  order.setShippingRegion(addr.get("region").toString());
            if (addr.get("zip") != null)     order.setShippingZip(addr.get("zip").toString());
            if (addr.get("country") != null) order.setShippingCountry(addr.get("country").toString());
        }

        if (payload.get("paymentMethod") != null) {
            order.setPaymentMethod(payload.get("paymentMethod").toString());
        }

        if (payload.get("delivery") instanceof Map) {
            Map<String, Object> delivery = (Map<String, Object>) payload.get("delivery");
            if (delivery.get("name") != null) order.setDeliveryMethod(delivery.get("name").toString());
            if (delivery.get("days") != null) order.setDeliveryDays(delivery.get("days").toString());
            if (delivery.get("price") != null) order.setDeliveryFee(new BigDecimal(delivery.get("price").toString()));
        }

        if (payload.get("subtotal") != null) {
            order.setSubtotal(new BigDecimal(payload.get("subtotal").toString()));
        }
        if (payload.get("promoCode") != null && !payload.get("promoCode").toString().isEmpty()) {
            order.setPromoCode(payload.get("promoCode").toString());
        }
        if (payload.get("discount") != null) {
            order.setDiscountAmount(new BigDecimal(payload.get("discount").toString()));
        }
        if (payload.get("totalAmount") != null) {
            order.setTotalAmount(new BigDecimal(payload.get("totalAmount").toString()));
        }

        Order savedOrder = orderRepository.save(order);

        List<Map<String, Object>> items = (List<Map<String, Object>>) payload.get("items");
        if (items != null) {
            for (Map<String, Object> itemData : items) {
                OrderItem orderItem = new OrderItem();
                orderItem.setOrder(savedOrder);

                if (itemData.get("productName") != null) {
                    orderItem.setProductName(itemData.get("productName").toString());
                }
                if (itemData.get("size") != null) {
                    orderItem.setSize(itemData.get("size").toString());
                }
                if (itemData.get("color") != null) {
                    orderItem.setColor(itemData.get("color").toString());
                }
                if (itemData.get("imageUrl") != null) {
                    orderItem.setImageUrl(itemData.get("imageUrl").toString());
                }
                if (itemData.get("brand") != null) {
                    orderItem.setBrand(itemData.get("brand").toString());
                }

                Integer qty = itemData.get("quantity") != null
                        ? Integer.valueOf(itemData.get("quantity").toString()) : 1;
                orderItem.setQuantity(qty);

                BigDecimal unitPrice = itemData.get("price") != null
                        ? new BigDecimal(itemData.get("price").toString()) : BigDecimal.ZERO;
                orderItem.setUnitPrice(unitPrice);
                orderItem.setPrice(unitPrice); // legacy
                orderItem.setItemSubtotal(unitPrice.multiply(BigDecimal.valueOf(qty)));

                orderItemRepository.save(orderItem);
            }
        }

        return savedOrder;
    }

    @Override
    public Order getOrderById(String orderId) {
        return orderRepository.findById(orderId).orElse(null);
    }

    @Override
    public List<Order> getAllOrders() {
        return orderRepository.findAll();
    }

    @Override
    public Order updateOrder(Order order) {
        return orderRepository.save(order);
    }

    @Override
    public void deleteOrder(String orderId) {
        orderRepository.deleteById(orderId);
    }

    @Override
    @Transactional
    public void deleteAllOrders() {
        orderItemRepository.deleteAll();
        orderRepository.deleteAll();
    }

    @Override
    public List<Order> getOrdersByEmail(String email) {
        return orderRepository.findByCustomerEmailOrderByCreatedAtDesc(email);
    }
}

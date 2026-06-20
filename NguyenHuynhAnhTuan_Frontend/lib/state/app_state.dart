import 'package:flutter/material.dart';
import '../models/models.dart';

class AppState extends ChangeNotifier {
  static final AppState _instance = AppState._internal();
  factory AppState() => _instance;
  AppState._internal();

  List<CartItem> cartItems = [];
  List<Product> favoriteProducts = [];
  
  List<Map<String, dynamic>> paymentCards = [];
  
  List<Map<String, String>> shippingAddresses = [];

  void initAddresses(String userName) {
    if (shippingAddresses.isEmpty) {
      shippingAddresses = [
        {
          'name': userName,
          'address': '15/18/09 Street 12, Tam Da Quarter, Truong Thanh Ward',
          'city': 'Ho Chi Minh City',
          'region': 'VietNam',
          'zip': '700000',
          'country': 'VietNam'
        },
        {
          'name': userName,
          'address': 'No. 2 Truong Sa Street, Gia Dinh Ward',
          'city': 'Ho Chi Minh City',
          'region': 'VietNam',
          'zip': '700000',
          'country': 'VietNam'
        },
        {
          'name': userName,
          'address': '68 Cach Mang Thang Tam Street, Thuan An Ward',
          'city': 'Ho Chi Minh City',
          'region': 'VietNam',
          'zip': '700000',
          'country': 'VietNam'
        },
      ];
    }
  }

  void initCards(String userName) {
    if (paymentCards.isEmpty) {
      paymentCards = [
        {
          'number': '3947',
          'holder': userName,
          'expiry': '05/23',
          'isVisa': false,
          'color': const Color(0xFF2D2D2D),
        },
        {
          'number': '4546',
          'holder': userName,
          'expiry': '11/22',
          'isVisa': true,
          'color': const Color(0xFF9E9E9E),
        },
      ];
    }
  }

  void addToCart(Product product, String size, String color) {
    final existing = cartItems.where(
      (item) =>
          item.product.id == product.id &&
          item.selectedSize == size &&
          item.selectedColor == color,
    );
    if (existing.isNotEmpty) {
      existing.first.quantity++;
    } else {
      cartItems.add(CartItem(product: product, selectedSize: size, selectedColor: color));
    }
    notifyListeners();
  }

  void removeFromCart(CartItem item) {
    cartItems.remove(item);
    notifyListeners();
  }

  void updateQuantity(CartItem item, int delta) {
    item.quantity += delta;
    if (item.quantity <= 0) removeFromCart(item);
    notifyListeners();
  }

  void toggleFavorite(Product product) {
    if (favoriteProducts.any((p) => p.id == product.id)) {
      favoriteProducts.removeWhere((p) => p.id == product.id);
      product.isFavorite = false;
    } else {
      favoriteProducts.add(product);
      product.isFavorite = true;
    }
    notifyListeners();
  }

  bool isFavorite(Product product) => favoriteProducts.any((p) => p.id == product.id);

  double get cartTotal => cartItems.fold(0, (sum, item) => sum + item.product.price * item.quantity);

  int get cartCount => cartItems.fold(0, (sum, item) => sum + item.quantity);

  void clearCart() {
    cartItems.clear();
    notifyListeners();
  }
}

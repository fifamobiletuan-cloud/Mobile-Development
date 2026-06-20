import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class PromoCode {
  final String code;
  final String title;
  final String discount;
  final String validity;
  final double discountPercent;
  final Color color;
  final String? imageUrl;

  const PromoCode({
    required this.code,
    required this.title,
    required this.discount,
    required this.validity,
    required this.discountPercent,
    required this.color,
    this.imageUrl,
  });
}

class Product {
  final String id;
  final String name;
  final String brand;
  final double price;
  final double? originalPrice;
  final double rating;
  final int reviewCount;
  final String imageUrl;
  final String description;
  final bool isNew;
  final int? discountPercent;
  final List<String> sizes;
  final List<String> colors;
  bool isFavorite;

  Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.price,
    this.originalPrice,
    required this.rating,
    required this.reviewCount,
    required this.imageUrl,
    this.description = '',
    this.isNew = false,
    this.discountPercent,
    this.sizes = const ['XS', 'S', 'M', 'L', 'XL'],
    this.colors = const ['Black', 'White', 'Red'],
    this.isFavorite = false,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id:              json['id']?.toString() ?? '',
      name:            json['product_name']?.toString() ?? '',
      brand:           json['product_type']?.toString() ?? 'Brand',
      price:           _parseDouble(json['sale_price']),
      originalPrice:   json['compare_price'] != null
                         ? _parseDouble(json['compare_price'])
                         : null,
      rating:          _parseDouble(json['rating']),
      reviewCount:     _parseInt(json['review_count']),
      imageUrl:        json['image_url']?.toString() ?? '',
      description:     json['short_description']?.toString() ?? '',
      isNew:           _parseBool(json['is_new']),
      discountPercent: json['discount_pct'] != null
                         ? _parseInt(json['discount_pct'])
                         : null,
    );
  }

  static double _parseDouble(dynamic v) {
    if (v is num) return v.toDouble();
    return double.tryParse(v?.toString() ?? '') ?? 0;
  }

  static int _parseInt(dynamic v) {
    if (v is num) return v.toInt();
    return int.tryParse(v?.toString() ?? '') ?? 0;
  }

  static bool _parseBool(dynamic v) {
    if (v is bool) return v;
    if (v is String) return v.toLowerCase() == 'true' || v == '1';
    if (v is int) return v != 0;
    return false;
  }
}

class CartItem {
  final Product product;
  int quantity;
  String selectedSize;
  String selectedColor;

  CartItem({
    required this.product,
    this.quantity = 1,
    required this.selectedSize,
    required this.selectedColor,
  });
}

class Order {
  final String orderNumber;
  final String date;
  final String trackingNumber;
  final int quantity;
  final double totalAmount;
  final String status;
  final String shippingAddress;
  final String paymentMethod;
  final String deliveryMethod;
  final double discountAmount;
  final String promoCode;
  final List<CartItem> items;

  Order({
    required this.orderNumber,
    required this.date,
    required this.trackingNumber,
    required this.quantity,
    required this.totalAmount,
    required this.status,
    required this.shippingAddress,
    required this.paymentMethod,
    required this.deliveryMethod,
    required this.discountAmount,
    required this.promoCode,
    required this.items,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    List<CartItem> parsedItems = [];
    int totalQty = 0;
    if (json['items'] != null) {
      for (var item in json['items']) {
        totalQty += (item['quantity'] as int?) ?? 0;
        parsedItems.add(CartItem(
          product: Product(
            id: item['id']?.toString() ?? '',
            name: item['productName'] ?? 'Unknown',
            brand: item['brand'] ?? '',
            price: (item['price'] ?? 0).toDouble(),
            rating: 0,
            reviewCount: 0,
            imageUrl: item['imageUrl'] ?? '',
          ),
          quantity: item['quantity'] ?? 1,
          selectedSize: item['size'] ?? '',
          selectedColor: item['color'] ?? '',
        ));
      }
    }

    String formattedDate = '';
    if (json['createdAt'] != null) {
      try {
        final dt = DateTime.parse(json['createdAt']).toLocal();
        formattedDate = '${dt.day.toString().padLeft(2, '0')}-${dt.month.toString().padLeft(2, '0')}-${dt.year}';
      } catch (_) {}
    }

    return Order(
      orderNumber: json['id']?.toString() ?? '',
      date: formattedDate,
      trackingNumber: 'TRK-${json['id'].toString().substring(0, 8).toUpperCase()}', // Mock tracking
      quantity: totalQty,
      totalAmount: (json['totalAmount'] ?? 0).toDouble(),
      status: json['status'] ?? 'Processing',
      shippingAddress: json['shippingAddress'] ?? '3 Newbridge Court, Chino Hills,\nCA 91709, United States',
      paymentMethod: json['paymentMethod'] ?? '**** **** **** 3947',
      deliveryMethod: json['deliveryMethod'] ?? 'FedEx, 3 days, \$15',
      discountAmount: (json['discountAmount'] ?? 0).toDouble(),
      promoCode: json['promoCode'] ?? '',
      items: parsedItems,
    );
  }
}

class Review {
  final int id;
  final String userName;
  final String personAvatar;
  final double rating;
  final String date;
  final String comment;
  final List<String>? photos;
  final int helpfulCount;

  Review({
    required this.id,
    required this.userName,
    required this.personAvatar,
    required this.rating,
    required this.date,
    required this.comment,
    this.photos,
    required this.helpfulCount,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json['id'] ?? 0,
      userName: json['personName'] ?? 'Unknown',
      personAvatar: json['personAvatar'] ?? 'https://i.pravatar.cc/150',
      rating: (json['rating'] ?? 0).toDouble(),
      date: _formatDate(json['createdAt']),
      comment: json['content'] ?? '',
      helpfulCount: json['helpfulCount'] ?? 0,
      photos: json['images'] != null ? List<String>.from(json['images']) : null,
    );
  }

  static String _formatDate(String? isoString) {
    if (isoString == null) return '';
    try {
      final dt = DateTime.parse(isoString).toLocal();
      final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
      return '${months[dt.month - 1]} ${dt.day}, ${dt.year}';
    } catch (_) {
      return '';
    }
  }
}

class AppData {
  static List<Product> products = [
    Product(
      id: '1',
      name: 'Evening Dress',
      brand: 'Dorothy Perkins',
      price: 12,
      originalPrice: 15,
      rating: 4.5,
      reviewCount: 9,
      imageUrl: 'https://images.unsplash.com/photo-1539008835657-9e8e9680c956?w=400',
      discountPercent: 20,
    ),
    Product(
      id: '2',
      name: 'Sport Dress',
      brand: 'Silky',
      price: 19,
      originalPrice: 22,
      rating: 4.5,
      reviewCount: 10,
      imageUrl: 'https://images.unsplash.com/photo-1515372039744-b8f02a3ae446?w=400',
      discountPercent: 15,
    ),
    Product(
      id: '3',
      name: 'Pullover',
      brand: 'Mango',
      price: 51,
      rating: 4.0,
      reviewCount: 3,
      imageUrl: 'https://images.unsplash.com/photo-1576566588028-4147f3842f27?w=400',
    ),
    Product(
      id: '4',
      name: 'Blouse',
      brand: 'Dorothy Perkins',
      price: 34,
      rating: 2.0,
      reviewCount: 9,
      imageUrl: 'https://images.unsplash.com/photo-1564257631407-4deb1f99d992?w=400',
    ),
    Product(
      id: '5',
      name: 'T-Shirt',
      brand: 'LOST PIN',
      price: 12,
      rating: 5.0,
      reviewCount: 10,
      imageUrl: 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400',
      isNew: true,
    ),
    Product(
      id: '6',
      name: 'Short Dress',
      brand: 'H&M',
      price: 19.99,
      rating: 4.5,
      reviewCount: 22,
      imageUrl: 'https://images.unsplash.com/photo-1562572159-4efd90232f22?w=400',
    ),
    Product(
      id: '7',
      name: 'T-Shirt SPANISH',
      brand: 'Mango',
      price: 9,
      originalPrice: 21,
      rating: 4.5,
      reviewCount: 3,
      imageUrl: 'https://images.unsplash.com/photo-1503341455253-b2e723bb3dbb?w=400',
      discountPercent: 20,
      isNew: true,
    ),
    Product(
      id: '8',
      name: 'Longsleeve Violeta',
      brand: 'Mango',
      price: 46,
      rating: 0,
      reviewCount: 0,
      imageUrl: 'https://images.unsplash.com/photo-1434389677669-e08b4cac3105?w=400',
      isNew: true,
    ),
    Product(
      id: '9',
      name: 'Shirt',
      brand: 'Lime',
      price: 32,
      originalPrice: 55,
      rating: 5.0,
      reviewCount: 10,
      imageUrl: 'https://images.unsplash.com/photo-1509631179647-0177331693ae?w=400',
      discountPercent: 30,
    ),
    Product(
      id: '10',
      name: 'T-Shirt',
      brand: 'Afternes',
      price: 39,
      originalPrice: 55,
      rating: 0,
      reviewCount: 0,
      imageUrl: 'https://images.unsplash.com/photo-1583743814966-8936f5b7be1a?w=400',
      discountPercent: 30,
    ),
  ];

  static List<Review> reviews = [
    Review(
      id: 1,
      userName: 'Helene Moore',
      personAvatar: 'https://i.pravatar.cc/150?u=1',
      rating: 5.0,
      date: 'June 5, 2019',
      helpfulCount: 5,
      comment:
          'The dress is great! Very classy and comfortable. It fit perfectly! I\'m 5\'7" and 130 pounds. I am a 34B chest. This dress would be too long for those who are shorter but could be hemmed. I wouldn\'t recommend it for those big chested as I am smaller chested and it fit me perfectly. The underarms were not too wide and the dress was made well.',
    ),
    Review(
      id: 2,
      userName: 'Kate Doe',
      personAvatar: 'https://i.pravatar.cc/150?u=2',
      rating: 4.0,
      date: 'June 4, 2019',
      helpfulCount: 2,
      comment:
          'The dress is great! Very classy and comfortable. It fit perfectly! I\'m 5\'7" and 130 pounds. I am a 34B chest.',
      photos: [
        'https://picsum.photos/200/300?random=11',
        'https://picsum.photos/200/300?random=12',
      ],
    ),
    Review(
      id: 3,
      userName: 'Anna Smith',
      personAvatar: 'https://i.pravatar.cc/150?u=3',
      rating: 5.0,
      date: 'June 1, 2019',
      helpfulCount: 10,
      comment: 'Absolutely gorgeous! I received so many compliments.',
    ),
  ];

  static List<Order> orders = [
    Order(
      orderNumber: '1947034',
      date: '05-12-2019',
      trackingNumber: 'IW3475453455',
      quantity: 3,
      totalAmount: 112,
      status: 'Delivered',
      shippingAddress: '',
      paymentMethod: '',
      deliveryMethod: '',
      discountAmount: 0,
      promoCode: '',
      items: [],
    ),
    Order(
      orderNumber: '1947035',
      date: '05-12-2019',
      trackingNumber: 'IW3475453456',
      quantity: 3,
      totalAmount: 112,
      status: 'Processing',
      shippingAddress: '',
      paymentMethod: '',
      deliveryMethod: '',
      discountAmount: 0,
      promoCode: '',
      items: [],
    ),
  ];

  static List<String> categories = [
    'Tops', 'Shirts & Blouses', 'Cardigans & Sweaters',
    'Knitwear', 'Blazers', 'Outerwear', 'Pants',
    'Jeans', 'Shorts', 'Skirts', 'Dresses',
  ];

  static List<String> brands = [
    'adidas', 'adidas Originals', 'Blend', 'Boutique Moschino',
    'Champion', 'Diesel', 'Jack & Jones', 'Naf Naf',
    'Red Valentino', 's.Oliver',
  ];

  static List<PromoCode> promoCodes = [
    const PromoCode(
      code: 'mypromocode2020',
      title: 'Personal offer',
      discount: '10%\noff',
      validity: '6 days remaining',
      discountPercent: 0.10,
      color: AppTheme.primary,
    ),
    const PromoCode(
      code: 'summer2020',
      title: 'Summer Sale',
      discount: '15%\noff',
      validity: '23 days remaining',
      discountPercent: 0.15,
      color: Colors.amber,
      imageUrl: 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=200',
    ),
    const PromoCode(
      code: 'personal22',
      title: 'Personal offer',
      discount: '22%\noff',
      validity: '6 days remaining',
      discountPercent: 0.22,
      color: AppTheme.black,
    ),
    const PromoCode(
      code: 'welcome50',
      title: 'Welcome Bonus',
      discount: '50%\noff',
      validity: '1 day remaining',
      discountPercent: 0.50,
      color: Colors.purple,
      imageUrl: 'https://images.unsplash.com/photo-1511285560929-80b456fea0bc?w=200',
    ),
    const PromoCode(
      code: 'flashsale30',
      title: 'Flash Sale',
      discount: '30%\noff',
      validity: '12 hours remaining',
      discountPercent: 0.30,
      color: Colors.orange,
    ),
    const PromoCode(
      code: 'fashionweek',
      title: 'Fashion Week',
      discount: '25%\noff',
      validity: '3 days remaining',
      discountPercent: 0.25,
      color: Colors.teal,
      imageUrl: 'https://images.unsplash.com/photo-1483985988355-763728e1935b?w=200',
    ),
    const PromoCode(
      code: 'vipmember',
      title: 'VIP Discount',
      discount: '40%\noff',
      validity: '30 days remaining',
      discountPercent: 0.40,
      color: Colors.indigo,
    ),
  ];
}

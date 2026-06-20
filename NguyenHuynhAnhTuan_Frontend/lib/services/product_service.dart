import 'dart:convert';
import 'dart:io' as dart_io;
import 'package:http/http.dart' as http;
import '../models/models.dart';

class ProductService {
  static const String _baseUrl = 'http://10.195.119.72:9090';
  static const Map<String, String> _headers = {
    'Cache-Control': 'no-cache, no-store, must-revalidate',
    'Pragma': 'no-cache',
    'Expires': '0',
  };

  static Future<List<Product>> fetchNewProducts() async {
    final response = await http.get(Uri.parse('$_baseUrl/products/new'), headers: _headers);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List list = data['products'];
      return list
          .map((e) => Product.fromJson(e))
          .where((p) => !p.imageUrl.startsWith('asset:'))
          .toList();
    }
    throw Exception('Lỗi tải sản phẩm New');
  }

  static Future<List<Product>> fetchSaleProducts() async {
    final response = await http.get(Uri.parse('$_baseUrl/products/sale'), headers: _headers);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List list = data['products'];
      return list
          .map((e) => Product.fromJson(e))
          .where((p) => !p.imageUrl.startsWith('asset:'))
          .toList();
    }
    throw Exception('Lỗi tải sản phẩm Sale');
  }

  static Future<List<Product>> fetchAllProducts() async {
    final response = await http.get(Uri.parse('$_baseUrl/products'), headers: _headers);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List list = data['products'];
      return list.map((e) => Product.fromJson(e)).toList();
    }
    throw Exception('Lỗi tải tất cả sản phẩm');
  }

  static Future<List<Product>> searchByImage(dart_io.File image) async {
    final request = http.MultipartRequest('POST', Uri.parse('$_baseUrl/products/visual-search'));
    request.files.add(await http.MultipartFile.fromPath('file', image.path));
    final response = await request.send();
    if (response.statusCode == 200) {
      final resStr = await response.stream.bytesToString();
      final data = jsonDecode(resStr);
      final List list = data['data'];
      return list.map((e) => Product.fromJson(e)).toList();
    }
    throw Exception('Kh�ng t�m th?y s?n ph?m ho?c l?i server');
  }

  static Future<List<Product>> searchByAi(String category, String color) async {
    final uri = Uri.parse('$_baseUrl/api/products/ai-search?category=${Uri.encodeComponent(category)}&color=${Uri.encodeComponent(color)}');
    final response = await http.get(uri, headers: _headers);
    if (response.statusCode == 200) {
      final data = jsonDecode(utf8.decode(response.bodyBytes));
      final List list = data['products'];
      return list.map((e) => Product.fromJson(e)).toList();
    }
    throw Exception('L?i khi l?c s?n ph?m t? AI data');
  }

  static Future<List<Review>> fetchReviews(String productId) async {
    final response = await http.get(Uri.parse('$_baseUrl/api/reviews/product/$productId'), headers: _headers);
    if (response.statusCode == 200) {
      final List data = jsonDecode(utf8.decode(response.bodyBytes));
      return data.map((e) => Review.fromJson(e)).toList();
    }
    return []; // Return empty list on error
  }

  static Future<Review?> submitReview({
    required String productId,
    required double rating,
    required String content,
    String? personName,
    String? personAvatar,
    List<String>? images,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/api/reviews/product/$productId'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'rating': rating,
          'content': content,
          'personName': personName,
          'personAvatar': personAvatar,
          'images': images,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(utf8.decode(response.bodyBytes));
        return Review.fromJson(data);
      } else {
        final errorData = jsonDecode(utf8.decode(response.bodyBytes));
        if (errorData['message'] != null) {
          throw Exception(errorData['message']);
        }
        throw Exception('Failed to submit review');
      }
    } catch (e) {
      rethrow;
    }
  }

  static Future<bool> deleteReview(int reviewId) async {
    try {
      final response = await http.delete(
        Uri.parse('$_baseUrl/api/reviews/$reviewId'),
        headers: _headers,
      );
      return response.statusCode == 200 || response.statusCode == 204;
    } catch (e) {
      return false;
    }
  }
}


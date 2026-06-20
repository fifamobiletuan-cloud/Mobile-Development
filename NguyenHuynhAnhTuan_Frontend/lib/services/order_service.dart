import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/models.dart';

class OrderService {
  static const String baseUrl = 'http://10.195.119.72:9090/api';

  static Future<bool> submitOrder(Map<String, dynamic> orderData) async {
    try {
      print('=== SUBMITTING ORDER TO: $baseUrl/orders/mobile ===');
      print('=== PAYLOAD: ${jsonEncode(orderData)} ===');

      final response = await http.post(
        Uri.parse('$baseUrl/orders/mobile'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(orderData),
      ).timeout(const Duration(seconds: 15));

      print('=== RESPONSE STATUS: ${response.statusCode} ===');
      print('=== RESPONSE BODY: ${response.body} ===');

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return true;
      }

      print('Order submit failed with status: ${response.statusCode}');
      return false;
    } on SocketException catch (e) {
      print('=== SOCKET ERROR (server unreachable): $e ===');
      return false;
    } on HttpException catch (e) {
      print('=== HTTP ERROR: $e ===');
      return false;
    } catch (e) {
      print('=== UNKNOWN ERROR: ${e.runtimeType} - $e ===');
      return false;
    }
  }

  static Future<List<Order>> fetchMyOrders(String email) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/orders/mobile/$email'),
      ).timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((e) => Order.fromJson(e)).toList();
      }
      print('Failed to load orders: ${response.statusCode}');
      return [];
    } catch (e) {
      print('=== FETCH ORDERS ERROR: $e ===');
      return [];
    }
  }
}

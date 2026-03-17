import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/order_model.dart';

class OrderApi {
  static const base = "http://192.168.1.5:5000/api/orders";
  // static const base = "http://192.168.1.5:5000/api/orders";

  static Map<String, String> get _headers => {
        "Content-Type": "application/json",
      };

  static Future<List<OrderModel>> getOrders() async {
    try {
      final res = await http
          .get(Uri.parse(base), headers: _headers)
          .timeout(const Duration(seconds: 10));

      if (res.statusCode != 200) {
        throw Exception("Failed to load orders: ${res.statusCode}");
      }

      final decoded = jsonDecode(res.body);

      List list;

      if (decoded is List) {
        list = decoded;
      }
      else if (decoded is Map && decoded['orders'] != null) {
        list = decoded['orders'];
      }
      else if (decoded is Map && decoded['data'] != null) {
        list = decoded['data'];
      } else {
        throw Exception("Invalid response format");
      }

      return list.map((e) => OrderModel.fromMap(e)).toList();
    } catch (e) {
      throw Exception("Order fetch error → $e");
    }
  }

  static Future<void> createOrder(OrderModel order) async {
    try {
      final res = await http
          .post(
            Uri.parse(base),
            headers: _headers,
            body: jsonEncode(order.toMap()),
          )
          .timeout(const Duration(seconds: 10));

      if (res.statusCode != 200 && res.statusCode != 201) {
        throw Exception("Order create failed: ${res.body}");
      }
    } catch (e) {
      throw Exception("Create order error → $e");
    }
  }

  static Future<void> updateStatus(String orderId, String status) async {
    try {
      final res = await http
          .put(
            Uri.parse("$base/$orderId"),
            headers: _headers,
            body: jsonEncode({"status": status}),
          )
          .timeout(const Duration(seconds: 10));

      if (res.statusCode != 200) {
        throw Exception("Status update failed: ${res.body}");
      }
    } catch (e) {
      throw Exception("Update status error → $e");
    }
  }

  static Future<void> deleteOrder(String id) async {
    try {
      final res = await http
          .delete(Uri.parse("$base/$id"), headers: _headers)
          .timeout(const Duration(seconds: 10));

      if (res.statusCode != 200) {
        throw Exception("Delete failed: ${res.body}");
      }
    } catch (e) {
      throw Exception("Delete order error → $e");
    }
  }
}

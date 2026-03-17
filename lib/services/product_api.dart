import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class ProductApi {
  // static const base = "http://192.168.1.5:5000/api/products";
  static const base = "http://192.168.1.5:5000/api/products";

  static Future<List<ProductModel>> getProducts() async {
    try {
      final res = await http.get(Uri.parse(base));

      if (res.statusCode != 200) {
        throw Exception("Failed to load products");
      }

      final decoded = jsonDecode(res.body);

      List list = [];

      if (decoded is List) {
        list = decoded;
      }

      else if (decoded is Map && decoded['data'] != null) {
        list = decoded['data'];
      }

      return list.map((e) => ProductModel.fromMap(e)).toList();
    } catch (e) {
      print("Product fetch error → $e");
      return [];
    }
  }

  static Future<void> add(ProductModel p) async {
    await http.post(
      Uri.parse(base),
      body: jsonEncode(p.toMap()),
      headers: {"Content-Type": "application/json"},
    );
  }

  static Future<void> update(ProductModel p) async {
    await http.put(
      Uri.parse("$base/${p.id}"),
      body: jsonEncode(p.toMap()),
      headers: {"Content-Type": "application/json"},
    );
  }

  static Future<void> delete(String id) async {
    await http.delete(Uri.parse("$base/$id"));
  }
}

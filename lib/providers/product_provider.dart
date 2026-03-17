import 'dart:async';
import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/product_api.dart';

class ProductProvider extends ChangeNotifier {
  List<ProductModel> _products = [];
  bool _loading = false;

  Timer? _timer; // 🔥 for auto iteration

  List<ProductModel> get products => _products;
  bool get loading => _loading;

  Future<void> init() async {
    await loadProducts();
  }

  Future<void> loadProducts() async {
    try {
      _loading = true;
      notifyListeners();

      _products = await ProductApi.getProducts();
    } catch (e) {
      debugPrint("Load error: $e");
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    await loadProducts();
  }

  void startAutoRefresh({int seconds = 5}) {
    _timer?.cancel();

    _timer = Timer.periodic(Duration(seconds: seconds), (_) => loadProducts());
  }

  void stopAutoRefresh() {
    _timer?.cancel();
  }

  Future<void> addProduct(ProductModel p) async {
    await ProductApi.add(p);
    await loadProducts();
  }

  Future<void> updateProduct(ProductModel p) async {
    await ProductApi.update(p);
    await loadProducts();
  }

  Future<void> deleteProduct(String id) async {
    await ProductApi.delete(id);
    await loadProducts();
  }

  @override
  void dispose() {
    stopAutoRefresh();
    super.dispose();
  }
}

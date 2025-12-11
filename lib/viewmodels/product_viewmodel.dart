import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/api_service.dart';

class ProductViewModel extends ChangeNotifier {
  final ApiService api = ApiService();

  List<Product> products = [];
  bool loading = false;

  Future<void> fetchProducts() async {
    loading = true;
    notifyListeners();

    try {
      products = await api.getProducts();
    } catch (e) {
      products = [];
    }

    loading = false;
    notifyListeners();
  }

  Future<void> addProduct(Product p) async {
    final newProduct = await api.createProduct(p);
    products.add(newProduct); // se refleja en la app inmediatamente
    notifyListeners();
  }

  Future<void> editProduct(Product p) async {
    if (p.id != null) {
      final updated = await api.updateProduct(p.id!, p);
      final index = products.indexWhere((e) => e.id == p.id);
      if (index != -1) {
        products[index] = updated; // se refleja en la app
        notifyListeners();
      }
    }
  }

  Future<void> removeProduct(int id) async {
    await api.deleteProduct(id);
    products.removeWhere((e) => e.id == id);
    notifyListeners();
  }
}

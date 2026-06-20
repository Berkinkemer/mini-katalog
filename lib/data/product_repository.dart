import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../models/product.dart';

/// Ürün verisini okumaktan sorumlu katman.
/// Şu an lokal JSON'dan okur; ileride kaynak değişse bile sadece burası değişir.
class ProductRepository {
  static const String _assetPath = 'assets/products.json';

  Future<List<Product>> loadProducts() async {
    final String jsonString = await rootBundle.loadString(_assetPath);
    final List<dynamic> jsonList = json.decode(jsonString) as List<dynamic>;
    return jsonList
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
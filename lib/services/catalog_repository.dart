import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/product.dart';

class CatalogRepository {
  Future<List<Product>> load() async {
    final raw = await rootBundle.loadString(
      'assets/data/products.json',
      cache: false,
    );
    return (jsonDecode(raw) as List<dynamic>)
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList(growable: false);
  }
}

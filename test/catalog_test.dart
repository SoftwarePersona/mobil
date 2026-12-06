import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/models/product.dart';
import 'package:mini_katalog/state/cart.dart';

void main() {
  final data =
      (jsonDecode(File('assets/data/products.json').readAsStringSync()) as List)
          .map((p) => Product.fromJson(p as Map<String, dynamic>))
          .toList();
  test('Katalog benzersiz kimlikler ve geçerli yerel görseller içerir', () {
    expect(data.length, 8);
    expect(data.map((p) => p.id).toSet().length, data.length);
    for (final p in data) {
      expect(p.price, greaterThan(0));
      expect(File(p.image).existsSync(), isTrue);
      expect(Product.fromJson(p.toJson()).toJson(), p.toJson());
    }
  });
  test('Sepet aynı ürünü birleştirir, adedi ve toplamı doğru hesaplar', () {
    final cart = Cart();
    addTearDown(cart.dispose);
    var notifications = 0;
    cart.addListener(() => notifications++);
    cart.add(data[0]);
    cart.add(data[0]);
    cart.add(data[1]);
    expect(cart.lines.length, 2);
    expect(cart.count, 3);
    expect(cart.total, 2 * data[0].price + data[1].price);
    cart.decrease(data[0]);
    expect(cart.lines.first.quantity, 1);
    cart.decrease(data[0]);
    expect(cart.lines.length, 1);
    cart.remove(data[1]);
    expect(cart.total, 0);
    expect(cart.count, 0);
    cart.decrease(data[1]);
    expect(notifications, 6);
  });
  test('Türkçe arama ve fiyat biçimi', () {
    expect(normalize('KIYI İZ ÇİZGİLİ'), 'kiyi iz cizgili');
    expect(money(149000), '1.490,00 ₺');
    expect(money(34950), '349,50 ₺');
  });
}

import 'package:flutter/foundation.dart';
import '../models/product.dart';

class Cart extends ChangeNotifier {
  final Map<String, CartLine> _lines = {};
  List<CartLine> get lines => List.unmodifiable(_lines.values);
  int get count => _lines.values.fold(0, (sum, line) => sum + line.quantity);
  int get total => _lines.values.fold(0, (sum, line) => sum + line.subtotal);
  void add(Product product) {
    _lines[product.id] = CartLine(
      product,
      (_lines[product.id]?.quantity ?? 0) + 1,
    );
    notifyListeners();
  }

  void decrease(Product product) {
    final line = _lines[product.id];
    if (line == null) return;
    if (line.quantity == 1) {
      _lines.remove(product.id);
    } else {
      _lines[product.id] = CartLine(product, line.quantity - 1);
    }
    notifyListeners();
  }

  void remove(Product product) {
    if (_lines.remove(product.id) != null) notifyListeners();
  }
}

class CartLine {
  const CartLine(this.product, this.quantity);
  final Product product;
  final int quantity;
  int get subtotal => product.price * quantity;
}

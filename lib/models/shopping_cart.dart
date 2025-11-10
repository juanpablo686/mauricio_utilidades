// lib/models/shopping_cart.dart
// Modelo ShoppingCart para gestionar productos

import 'product.dart';

class ShoppingCart {
  final List<Product> _items = [];

  List<Product> get items => List.unmodifiable(_items);

  void add(Product product) => _items.add(product);

  void removeAt(int index) {
    if (index >= 0 && index < _items.length) {
      _items.removeAt(index);
    }
  }

  double subtotal() => _items.fold(0.0, (sum, product) => sum + product.price);

  /// Aplica descuento en porcentaje (por ejemplo 10 para 10%)
  double applyDiscount(double percent) {
    final sub = subtotal();
    return sub * (1 - percent / 100);
  }

  double totalWithTax({double discountPercent = 0.0, double taxPercent = 21.0}) {
    final afterDiscount = applyDiscount(discountPercent);
    final total = afterDiscount * (1 + taxPercent / 100);
    return double.parse(total.toStringAsFixed(2));
  }

  void clear() => _items.clear();
}
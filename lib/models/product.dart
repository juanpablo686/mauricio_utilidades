// lib/models/product.dart
// Modelo Product para el carrito de compras

class Product {
  final String name;
  final double price;

  Product(this.name, this.price);

  @override
  String toString() => 'Product(name: $name, price: \$${price.toStringAsFixed(2)})';
}
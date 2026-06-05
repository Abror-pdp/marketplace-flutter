import 'package:flutter/foundation.dart';
import '../../domain/entities/product.dart';

class CartItem {
  final Product product;
  int quantity;
  CartItem(this.product, [this.quantity = 1]);
}

class Cart extends ChangeNotifier {
  final List<CartItem> _items = [];
  List<CartItem> get items => _items;

  double get total =>
      _items.fold(0, (sum, it) => sum + it.product.price * it.quantity);
  int get count => _items.fold(0, (sum, it) => sum + it.quantity);

  void add(Product p, [int qty = 1]) {
    final existing = _items.where((it) => it.product.id == p.id).toList();
    if (existing.isNotEmpty) {
      existing.first.quantity += qty;
    } else {
      _items.add(CartItem(p, qty));
    }
    notifyListeners();
  }

  void increment(CartItem item) {
    item.quantity++;
    notifyListeners();
  }

  void decrement(CartItem item) {
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      _items.remove(item);
    }
    notifyListeners();
  }

  void remove(CartItem item) {
    _items.remove(item);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}

final cart = Cart();

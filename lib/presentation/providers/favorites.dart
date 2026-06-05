import 'package:flutter/foundation.dart';
import '../../domain/entities/product.dart';

class Favorites extends ChangeNotifier {
  final List<Product> _items = [];
  List<Product> get items => _items;

  bool isFavorite(Product p) => _items.any((e) => e.id == p.id);

  void toggle(Product p) {
    if (isFavorite(p)) {
      _items.removeWhere((e) => e.id == p.id);
    } else {
      _items.add(p);
    }
    notifyListeners();
  }
}

final favorites = Favorites();

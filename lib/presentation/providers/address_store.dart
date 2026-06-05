import 'package:flutter/foundation.dart';

class Address {
  final String title; // "Uy", "Ish" va h.k.
  final String fullName;
  final String phone;
  final String detail;

  const Address({
    required this.title,
    required this.fullName,
    required this.phone,
    required this.detail,
  });
}

class AddressStore extends ChangeNotifier {
  final List<Address> _items = [];
  List<Address> get items => List.unmodifiable(_items);

  void add(Address a) {
    _items.add(a);
    notifyListeners();
  }

  void removeAt(int i) {
    _items.removeAt(i);
    notifyListeners();
  }
}

final addressStore = AddressStore();

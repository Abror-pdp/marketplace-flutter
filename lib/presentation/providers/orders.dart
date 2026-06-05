import 'package:flutter/foundation.dart';
import '../../domain/entities/order.dart';

class Orders extends ChangeNotifier {
  final List<CustomerOrder> _orders = [];
  List<CustomerOrder> get orders => List.unmodifiable(_orders.reversed);

  void addOrder(CustomerOrder order) {
    _orders.add(order);
    notifyListeners();
  }
}

final orders = Orders();

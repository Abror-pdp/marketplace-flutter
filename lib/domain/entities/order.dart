import 'product.dart';

class OrderItem {
  final Product product;
  final int quantity;
  const OrderItem(this.product, this.quantity);
}

class CustomerOrder {
  final String id;
  final List<OrderItem> items;
  final double total;
  final String fullName;
  final String phone;
  final String address;
  final String cardLast4; // faqat oxirgi 4 raqam saqlanadi (xavfsizlik)
  final DateTime date;
  final String status;

  const CustomerOrder({
    required this.id,
    required this.items,
    required this.total,
    required this.fullName,
    required this.phone,
    required this.address,
    required this.cardLast4,
    required this.date,
    this.status = 'Yangi',
  });
}

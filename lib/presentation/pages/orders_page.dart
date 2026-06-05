import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../providers/orders.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buyurtmalarim')),
      body: ListenableBuilder(
        listenable: orders,
        builder: (_, __) {
          if (orders.orders.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.receipt_long_outlined,
                      size: 64, color: Colors.grey),
                  SizedBox(height: 12),
                  Text('Hali buyurtma yo\'q',
                      style: TextStyle(color: Colors.grey)),
                ],
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: orders.orders.length,
            itemBuilder: (_, i) {
              final o = orders.orders[i];
              return Card(
                child: ExpansionTile(
                  leading: const CircleAvatar(
                    backgroundColor: AppColors.primary,
                    child: Icon(Icons.shopping_bag, color: Colors.white),
                  ),
                  title: Text(o.id,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(
                      '${o.date.day}.${o.date.month}.${o.date.year}  •  ${o.status}'),
                  trailing: Text('\$${o.total.toStringAsFixed(2)}',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary)),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ...o.items.map((it) => Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 40,
                                      height: 40,
                                      color: Colors.white,
                                      padding: const EdgeInsets.all(4),
                                      child: Image.network(it.product.imageUrl,
                                          fit: BoxFit.contain,
                                          errorBuilder: (_, __, ___) =>
                                              const Icon(Icons.broken_image)),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                        child: Text(it.product.name,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis)),
                                    Text('x${it.quantity}'),
                                  ],
                                ),
                              )),
                          const Divider(),
                          Row(
                            children: [
                              const Icon(Icons.location_on,
                                  size: 16, color: Colors.grey),
                              const SizedBox(width: 6),
                              Expanded(child: Text(o.address)),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(Icons.credit_card,
                                  size: 16, color: Colors.grey),
                              const SizedBox(width: 6),
                              Text('**** ${o.cardLast4}'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}

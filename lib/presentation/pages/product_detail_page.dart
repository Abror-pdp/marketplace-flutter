import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../../domain/entities/product.dart';
import '../providers/cart.dart';
import '../providers/favorites.dart';

class ProductDetailPage extends StatefulWidget {
  final Product product;
  const ProductDetailPage({super.key, required this.product});
  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  int _qty = 1;

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    return Scaffold(
      appBar: AppBar(
        title: Text(p.name, maxLines: 1, overflow: TextOverflow.ellipsis),
        actions: [
          ListenableBuilder(
            listenable: favorites,
            builder: (_, __) => IconButton(
              icon: Icon(
                favorites.isFavorite(p)
                    ? Icons.favorite
                    : Icons.favorite_border,
                color: favorites.isFavorite(p) ? Colors.red : null,
              ),
              onPressed: () => favorites.toggle(p),
            ),
          ),
        ],
      ),
      body: ListView(
        children: [
          Container(
            color: Colors.white,
            height: 280,
            padding: const EdgeInsets.all(20),
            child: Hero(
              tag: 'product_${p.id}',
              child: Image.network(p.imageUrl,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) =>
                      const Icon(Icons.broken_image, size: 60)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Chip(label: Text(p.category)),
                const SizedBox(height: 10),
                Text(p.name,
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 20),
                    const SizedBox(width: 4),
                    Text('${p.rating}',
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text('  (${p.ratingCount} sharh)',
                        style: const TextStyle(color: Colors.grey)),
                  ],
                ),
                const SizedBox(height: 12),
                Text('\$${p.price.toStringAsFixed(2)}',
                    style: const TextStyle(
                        fontSize: 26,
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                const Text('Tavsif',
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 6),
                Text(p.description, style: const TextStyle(height: 1.6)),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(12),
        child: SafeArea(
          child: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade400),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove),
                      onPressed: () =>
                          setState(() => _qty = _qty > 1 ? _qty - 1 : 1),
                    ),
                    Text('$_qty',
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: () => setState(() => _qty++),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.icon(
                  onPressed: () {
                    cart.add(p, _qty);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text('Savatga qo\'shildi'),
                          duration: Duration(seconds: 1)),
                    );
                  },
                  icon: const Icon(Icons.add_shopping_cart),
                  label: const Text('Savatga qo\'shish'),
                  style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(52)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

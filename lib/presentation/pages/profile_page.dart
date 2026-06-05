import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../providers/orders.dart';
import '../providers/favorites.dart';
import '../providers/cart.dart';
import '../providers/auth_store.dart';
import 'login_page.dart';
import 'orders_page.dart';
import 'addresses_page.dart';
import 'settings_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: ListView(
        children: [
          // Profil sarlavhasi — kirgan foydalanuvchi ma'lumoti
          ListenableBuilder(
            listenable: authStore,
            builder: (_, __) {
              final user = authStore.current;
              return Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: AppTheme.brandGradient,
                ),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 36,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.person,
                          size: 40, color: AppColors.primary),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(user?.name ?? 'Mehmon',
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold)),
                          const SizedBox(height: 4),
                          Text(user?.email ?? '',
                              style: const TextStyle(color: Colors.white70)),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),

          // Statistika
          ListenableBuilder(
            listenable: Listenable.merge([orders, favorites, cart]),
            builder: (_, __) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _statCard(Icons.shopping_bag, '${orders.orders.length}',
                      'Buyurtma'),
                  const SizedBox(width: 12),
                  _statCard(
                      Icons.favorite, '${favorites.items.length}', 'Sevimli'),
                  const SizedBox(width: 12),
                  _statCard(Icons.shopping_cart, '${cart.count}', 'Savatda'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          _menuTile(context,
              icon: Icons.shopping_bag_outlined,
              title: 'Buyurtmalarim',
              page: const OrdersPage()),
          _menuTile(context,
              icon: Icons.location_on_outlined,
              title: 'Manzillarim',
              page: const AddressesPage()),
          _menuTile(context,
              icon: Icons.settings_outlined,
              title: 'Sozlamalar',
              page: const SettingsPage()),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Card(
              child: ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title:
                    const Text('Chiqish', style: TextStyle(color: Colors.red)),
                onTap: () {
                  authStore.logout();
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginPage()),
                    (route) => false,
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _statCard(IconData icon, String value, String label) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            children: [
              Icon(icon, color: AppColors.primary),
              const SizedBox(height: 6),
              Text(value,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              Text(label,
                  style: const TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _menuTile(BuildContext context,
      {required IconData icon, required String title, required Widget page}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      child: Card(
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: AppColors.primary.withOpacity(0.1),
            child: Icon(icon, color: AppColors.primary),
          ),
          title: Text(title),
          trailing: const Icon(Icons.chevron_right),
          onTap: () =>
              Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
        ),
      ),
    );
  }
}

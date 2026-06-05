import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../providers/address_store.dart';

class AddressesPage extends StatelessWidget {
  const AddressesPage({super.key});

  void _showAddSheet(BuildContext context) {
    final title = TextEditingController();
    final name = TextEditingController();
    final phone = TextEditingController();
    final detail = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 16,
          bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
        ),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Yangi manzil qo\'shish',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              TextFormField(
                controller: title,
                decoration: const InputDecoration(
                  labelText: 'Nomi (Uy, Ish...)',
                  prefixIcon: Icon(Icons.label_outline),
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Nom kiriting' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: name,
                decoration: const InputDecoration(
                  labelText: 'To\'liq ism',
                  prefixIcon: Icon(Icons.person_outline),
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Ism kiriting' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: phone,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Telefon',
                  prefixIcon: Icon(Icons.phone_outlined),
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    v == null || v.length < 7 ? 'Raqam kiriting' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: detail,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Manzil',
                  prefixIcon: Icon(Icons.location_on_outlined),
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Manzil kiriting' : null,
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    addressStore.add(Address(
                      title: title.text.trim(),
                      fullName: name.text.trim(),
                      phone: phone.text.trim(),
                      detail: detail.text.trim(),
                    ));
                    Navigator.pop(ctx);
                  }
                },
                style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(50)),
                child: const Text('Saqlash'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Manzillarim')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddSheet(context),
        icon: const Icon(Icons.add),
        label: const Text('Qo\'shish'),
      ),
      body: ListenableBuilder(
        listenable: addressStore,
        builder: (_, __) {
          if (addressStore.items.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.location_off_outlined,
                      size: 64, color: Colors.grey),
                  SizedBox(height: 12),
                  Text('Hali manzil yo\'q',
                      style: TextStyle(color: Colors.grey)),
                ],
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: addressStore.items.length,
            itemBuilder: (_, i) {
              final a = addressStore.items[i];
              return Card(
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: AppColors.primary,
                    child: Icon(Icons.location_on, color: Colors.white),
                  ),
                  title: Text(a.title,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('${a.fullName} • ${a.phone}\n${a.detail}'),
                  isThreeLine: true,
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    onPressed: () => addressStore.removeAt(i),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

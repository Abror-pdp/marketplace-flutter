import 'package:flutter/material.dart';
import 'payment_page.dart';

class AddressPage extends StatefulWidget {
  const AddressPage({super.key});
  @override
  State<AddressPage> createState() => _AddressPageState();
}

class _AddressPageState extends State<AddressPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _address = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _address.dispose();
    super.dispose();
  }

  void _next() {
    if (_formKey.currentState!.validate()) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => PaymentPage(
            fullName: _name.text.trim(),
            phone: _phone.text.trim(),
            address: _address.text.trim(),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Yetkazib berish manzili')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildStepIndicator(0),
            const SizedBox(height: 20),
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(
                labelText: 'To\'liq ism',
                prefixIcon: Icon(Icons.person_outline),
                border: OutlineInputBorder(),
              ),
              validator: (v) =>
                  v == null || v.trim().isEmpty ? 'Ismni kiriting' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _phone,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Telefon raqami',
                prefixIcon: Icon(Icons.phone_outlined),
                hintText: '+998 90 123 45 67',
                border: OutlineInputBorder(),
              ),
              validator: (v) => v == null || v.trim().length < 7
                  ? 'To\'g\'ri raqam kiriting'
                  : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _address,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Manzil',
                prefixIcon: Icon(Icons.location_on_outlined),
                hintText: 'Shahar, ko\'cha, uy raqami',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
              validator: (v) =>
                  v == null || v.trim().isEmpty ? 'Manzilni kiriting' : null,
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: SafeArea(
          child: FilledButton(
            onPressed: _next,
            style:
                FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
            child: const Text('Davom etish'),
          ),
        ),
      ),
    );
  }
}

// Checkout bosqich indikatori (3 sahifada ham ishlatamiz)
Widget _buildStepIndicator(int active) {
  const steps = ['Manzil', 'To\'lov', 'Tasdiq'];
  return Row(
    children: List.generate(steps.length, (i) {
      final done = i <= active;
      return Expanded(
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                    child: Container(
                        height: 3,
                        color: i == 0
                            ? Colors.transparent
                            : (i <= active
                                ? const Color(0xFF1F4E79)
                                : Colors.grey.shade300))),
                CircleAvatar(
                  radius: 14,
                  backgroundColor:
                      done ? const Color(0xFF1F4E79) : Colors.grey.shade300,
                  child: Text('${i + 1}',
                      style: TextStyle(
                          color: done ? Colors.white : Colors.black54,
                          fontSize: 12)),
                ),
                Expanded(
                    child: Container(
                        height: 3,
                        color: i == steps.length - 1
                            ? Colors.transparent
                            : (i < active
                                ? const Color(0xFF1F4E79)
                                : Colors.grey.shade300))),
              ],
            ),
            const SizedBox(height: 4),
            Text(steps[i], style: const TextStyle(fontSize: 11)),
          ],
        ),
      );
    }),
  );
}

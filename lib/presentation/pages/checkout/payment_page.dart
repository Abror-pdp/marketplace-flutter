import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/theme.dart';
import '../../providers/cart.dart';
import '../../providers/orders.dart';
import '../../../domain/entities/order.dart';
import 'order_success_page.dart';

class PaymentPage extends StatefulWidget {
  final String fullName;
  final String phone;
  final String address;
  const PaymentPage({
    super.key,
    required this.fullName,
    required this.phone,
    required this.address,
  });

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  final _formKey = GlobalKey<FormState>();
  final _card = TextEditingController();
  final _expiry = TextEditingController();
  final _cvv = TextEditingController();

  @override
  void dispose() {
    _card.dispose();
    _expiry.dispose();
    _cvv.dispose();
    super.dispose();
  }

  void _placeOrder() {
    if (!_formKey.currentState!.validate()) return;

    final digits = _card.text.replaceAll(' ', '');
    final last4 =
        digits.length >= 4 ? digits.substring(digits.length - 4) : digits;

    final order = CustomerOrder(
      id: 'ORD-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
      items: cart.items.map((e) => OrderItem(e.product, e.quantity)).toList(),
      total: cart.total,
      fullName: widget.fullName,
      phone: widget.phone,
      address: widget.address,
      cardLast4: last4,
      date: DateTime.now(),
    );

    orders.addOrder(order);
    cart.clear();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => OrderSuccessPage(order: order)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('To\'lov ma\'lumotlari')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Karta vizual ko'rinishi
            Container(
              height: 180,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: const LinearGradient(
                  colors: [AppColors.primary, Color(0xFF3B82C4)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(Icons.credit_card, color: Colors.white, size: 32),
                      Text('VISA',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              fontStyle: FontStyle.italic)),
                    ],
                  ),
                  const Spacer(),
                  Text(
                    _card.text.isEmpty ? '**** **** **** ****' : _card.text,
                    style: const TextStyle(
                        color: Colors.white, fontSize: 20, letterSpacing: 2),
                  ),
                  const Spacer(),
                  Text(
                    widget.fullName.isEmpty
                        ? 'KARTA EGASI'
                        : widget.fullName.toUpperCase(),
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            TextFormField(
              controller: _card,
              keyboardType: TextInputType.number,
              onChanged: (_) => setState(() {}),
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(16),
                _CardNumberFormatter(),
              ],
              decoration: const InputDecoration(
                labelText: 'Karta raqami',
                prefixIcon: Icon(Icons.credit_card),
                hintText: '1234 5678 9012 3456',
                border: OutlineInputBorder(),
              ),
              validator: (v) {
                final d = (v ?? '').replaceAll(' ', '');
                return d.length < 16 ? '16 raqamli karta kiriting' : null;
              },
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _expiry,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(4),
                      _ExpiryFormatter(),
                    ],
                    decoration: const InputDecoration(
                      labelText: 'Amal qilish (MM/YY)',
                      hintText: '12/27',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) => (v ?? '').length < 5 ? 'MM/YY' : null,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: _cvv,
                    keyboardType: TextInputType.number,
                    obscureText: true,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(3),
                    ],
                    decoration: const InputDecoration(
                      labelText: 'CVV',
                      hintText: '123',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) => (v ?? '').length < 3 ? 'CVV' : null,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        child: SafeArea(
          child: ListenableBuilder(
            listenable: cart,
            builder: (_, __) => FilledButton(
              onPressed: _placeOrder,
              style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(52)),
              child: Text('To\'lash — \$${cart.total.toStringAsFixed(2)}'),
            ),
          ),
        ),
      ),
    );
  }
}

// Karta raqamini "1234 5678 ..." ko'rinishida formatlaydi
class _CardNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final digits = newValue.text.replaceAll(' ', '');
    final buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      if (i > 0 && i % 4 == 0) buffer.write(' ');
      buffer.write(digits[i]);
    }
    return TextEditingValue(
      text: buffer.toString(),
      selection: TextSelection.collapsed(offset: buffer.length),
    );
  }
}

// Amal qilish muddatini "MM/YY" qiladi
class _ExpiryFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final digits = newValue.text.replaceAll('/', '');
    final buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      if (i == 2) buffer.write('/');
      buffer.write(digits[i]);
    }
    return TextEditingValue(
      text: buffer.toString(),
      selection: TextSelection.collapsed(offset: buffer.length),
    );
  }
}

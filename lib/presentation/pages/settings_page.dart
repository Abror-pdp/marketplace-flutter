import 'package:flutter/material.dart';
import '../../core/theme.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notifications = true;
  bool _emailUpdates = false;
  String _language = 'O\'zbek';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sozlamalar')),
      body: ListView(
        children: [
          _section('Umumiy'),
          ListenableBuilder(
            listenable: themeController,
            builder: (_, __) => SwitchListTile(
              secondary: Icon(
                  themeController.isDark ? Icons.dark_mode : Icons.light_mode),
              title: const Text('Qorong\'i rejim'),
              value: themeController.isDark,
              onChanged: (_) => themeController.toggle(),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text('Til'),
            subtitle: Text(_language),
            onTap: () {
              showDialog(
                context: context,
                builder: (ctx) => SimpleDialog(
                  title: const Text('Tilni tanlang'),
                  children: ['O\'zbek', 'Русский', 'English']
                      .map((l) => RadioListTile<String>(
                            title: Text(l),
                            value: l,
                            groupValue: _language,
                            onChanged: (v) {
                              setState(() => _language = v!);
                              Navigator.pop(ctx);
                            },
                          ))
                      .toList(),
                ),
              );
            },
          ),
          const Divider(),
          _section('Bildirishnomalar'),
          SwitchListTile(
            secondary: const Icon(Icons.notifications_outlined),
            title: const Text('Push bildirishnomalar'),
            value: _notifications,
            onChanged: (v) => setState(() => _notifications = v),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.email_outlined),
            title: const Text('Email yangiliklari'),
            value: _emailUpdates,
            onChanged: (v) => setState(() => _emailUpdates = v),
          ),
          const Divider(),
          _section('Boshqa'),
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Ilova haqida'),
            subtitle: Text('MarketPlace v1.0'),
          ),
        ],
      ),
    );
  }

  Widget _section(String title) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
        child: Text(title,
            style: const TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 13)),
      );
}

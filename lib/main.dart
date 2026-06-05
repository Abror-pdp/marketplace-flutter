import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'presentation/pages/login_page.dart';

void main() => runApp(const MarketplaceApp());

class MarketplaceApp extends StatelessWidget {
  const MarketplaceApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: themeController,
      builder: (_, __) => MaterialApp(
        title: 'MarketPlace',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: themeController.mode,
        home: const LoginPage(),
      ),
    );
  }
}

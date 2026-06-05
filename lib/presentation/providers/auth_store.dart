import 'package:flutter/foundation.dart';

class User {
  final String name;
  final String email;
  final String password;
  const User({required this.name, required this.email, required this.password});
}

class AuthStore extends ChangeNotifier {
  // Foydalanuvchilar ro'yxati (List ga saqlanadi)
  final List<User> _users = [
    // Sinash uchun tayyor hisob:
    const User(name: 'Test User', email: 'test@mail.uz', password: '12345678'),
  ];

  User? _current;
  User? get current => _current;
  bool get isLoggedIn => _current != null;

  // Ro'yxatdan o'tish. Muvaffaqiyatli bo'lsa null, xato bo'lsa xabar qaytaradi.
  String? register(String name, String email, String password) {
    final exists =
        _users.any((u) => u.email.toLowerCase() == email.toLowerCase());
    if (exists) return 'Bu email allaqachon ro\'yxatdan o\'tgan';
    final user = User(name: name, email: email, password: password);
    _users.add(user);
    _current = user; // ro'yxatdan o'tgach avtomatik kirish
    notifyListeners();
    return null;
  }

  // Kirish. Muvaffaqiyatli bo'lsa null, xato bo'lsa xabar qaytaradi.
  String? login(String email, String password) {
    final matches = _users.where(
      (u) =>
          u.email.toLowerCase() == email.toLowerCase() &&
          u.password == password,
    );
    if (matches.isEmpty) return 'Email yoki parol noto\'g\'ri';
    _current = matches.first;
    notifyListeners();
    return null;
  }

  void logout() {
    _current = null;
    notifyListeners();
  }
}

final authStore = AuthStore();

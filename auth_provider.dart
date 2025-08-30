import 'package:flutter/material.dart';

class AuthProvider with ChangeNotifier {
  String? _userEmail;

  // Store registered users dynamically
  final Map<String, String> _users = {
    "test@example.com": "12345678" // default test user
  };

  String? get userEmail => _userEmail;
  bool get isLoggedIn => _userEmail != null;

  bool login(String email, String password) {
    email = email.trim();
    password = password.trim();
    if (_users.containsKey(email) && _users[email] == password) {
      _userEmail = email;
      notifyListeners();
      return true;
    }
    return false;
  }

  bool register(String email, String password) {
    email = email.trim();
    password = password.trim();
    if (_users.containsKey(email)) return false;
    _users[email] = password;
    _userEmail = email;
    notifyListeners();
    return true;
  }

  void logout() {
    _userEmail = null;
    notifyListeners();
  }
}

import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _service = AuthService();
  bool isAuthenticated = false;

  Future<bool> login(String email, String password) async {
    isAuthenticated = _service.login(email, password);
    notifyListeners();
    return isAuthenticated;
  }

  void logout() {
    isAuthenticated = false;
    notifyListeners();
  }
}

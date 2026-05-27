import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService extends ChangeNotifier {
  bool _isAuthenticated = false;
  bool _isLoading = false;
  String? _error;

  bool get isAuthenticated => _isAuthenticated;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<bool> login(String accountNo, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    // Demo credentials
    if ((accountNo == 'NL-48291' || accountNo == 'demo') &&
        (password == '1234' || password == 'demo')) {
      _isAuthenticated = true;
      _isLoading = false;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', true);
      await prefs.setString('accountNo', accountNo);
      notifyListeners();
      return true;
    } else {
      _error = 'Invalid account number or password.';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> checkSavedLogin() async {
    final prefs = await SharedPreferences.getInstance();
    _isAuthenticated = prefs.getBool('isLoggedIn') ?? false;
    notifyListeners();
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('isLoggedIn');
    _isAuthenticated = false;
    notifyListeners();
  }
}

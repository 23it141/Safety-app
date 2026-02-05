import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider with ChangeNotifier {
  bool _isLoggedIn = false;
  String? _userName;
  String? _userEmail;

  bool get isLoggedIn => _isLoggedIn;
  String? get userName => _userName;

  AuthProvider() {
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    _isLoggedIn = prefs.getBool('is_logged_in') ?? false;
    _userName = prefs.getString('user_name');
    notifyListeners();
  }

  Future<void> login(String email, String password) async {
    // Mock login logic
    await Future.delayed(const Duration(seconds: 1));
    if (email.isNotEmpty && password.length > 5) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('is_logged_in', true);
      await prefs.setString('user_name', "User"); // In real app, get from API
      _isLoggedIn = true;
      _userName = "User";
      notifyListeners();
    } else {
      throw Exception("Invalid credentials");
    }
  }

  Future<void> register(String name, String email, String password) async {
    // Mock registration
    await Future.delayed(const Duration(seconds: 1));
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_logged_in', true);
    await prefs.setString('user_name', name);
    _isLoggedIn = true;
    _userName = name;
    notifyListeners();
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear(); // Clears all, maybe be careful if we have other settings
    // Better: await prefs.remove('is_logged_in'); await prefs.remove('user_name');
    _isLoggedIn = false;
    _userName = null;
    notifyListeners();
  }
}

import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/database_helper.dart';

import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? _currentUser;
  bool _isLoading = false;
  String? _error;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _currentUser != null;

  static const String _keyUserId = 'user_id';

  // Try Auto Login
  Future<bool> tryAutoLogin() async {
    final prefs = await SharedPreferences.getInstance();
    if (!prefs.containsKey(_keyUserId)) return false;

    final email = prefs.getString('user_email');
    final password = prefs.getString('user_password'); 
    // Note: Storing password in plain text is not secure in production, 
    // but using this for simplicity as per requirements. 
    // Ideally use FlutterSecureStorage.

    if (email != null && password != null) {
      return await login(email, password);
    }
    return false;
  }

  // Sign Up
  Future<bool> signup({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String designation,
    required String employeeId,
  }) async {
    try {
      _setLoading(true);
      
      // Check if user exists
      final exists = await DatabaseHelper.instance.checkUserExists(email);
      if (exists) {
        _error = 'User with this email already exists';
        _setLoading(false);
        return false;
      }

      final newUser = UserModel(
        name: name,
        email: email,
        phone: phone,
        password: password,
        designation: designation,
        employeeId: employeeId,
      );

      await DatabaseHelper.instance.insertUser(newUser);
      
      // Login logic
      _currentUser = newUser;
      await _saveUserSession(email, password, newUser.id);

      _error = null;
      _setLoading(false);
      return true;
    } catch (e) {
      _error = e.toString();
      _setLoading(false);
      return false;
    }
  }

  // Login
  Future<bool> login(String email, String password) async {
    try {
      _setLoading(true);
      
      final user = await DatabaseHelper.instance.getUser(email, password);
      
      if (user != null) {
        _currentUser = user;
        await _saveUserSession(email, password, user.id);
        _error = null;
        _setLoading(false);
        return true;
      } else {
        _error = 'Invalid email or password';
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _error = e.toString();
      _setLoading(false);
      return false;
    }
  }

  Future<void> _saveUserSession(String email, String password, int? id) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_email', email);
    await prefs.setString('user_password', password);
    if (id != null) await prefs.setInt(_keyUserId, id);
    // Persist onboarding complete too
    await prefs.setBool('onboarding_complete', true);
  }

  // Logout
  Future<void> logout() async {
    _currentUser = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyUserId);
    await prefs.remove('user_email');
    await prefs.remove('user_password');
    // Keep onboarding_complete as true
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}

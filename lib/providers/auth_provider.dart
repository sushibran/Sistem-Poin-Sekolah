import 'package:flutter/material.dart';
import '../services/auth_service.dart';

enum AuthState { idle, loading, success, error }

class AuthProvider extends ChangeNotifier {
  final _service = AuthService();

  AuthState _state = AuthState.idle;
  String _errorMessage = '';
  bool _isLoggedIn = false;

  AuthState get state => _state;
  String get errorMessage => _errorMessage;
  bool get isLoggedIn => _isLoggedIn;

  Future<void> checkLogin() async {
    _isLoggedIn = await _service.isLoggedIn();
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    _state = AuthState.loading;
    notifyListeners();

    try {
      final token = await _service.login(email, password);
      if (token != null) {
        _state = AuthState.success;
        _isLoggedIn = true;
        notifyListeners();
        return true;
      } else {
        _state = AuthState.error;
        _errorMessage = 'Email atau password salah';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _state = AuthState.error;
      _errorMessage = 'Koneksi gagal: $e';
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    await _service.logout();
    _isLoggedIn = false;
    _state = AuthState.idle;
    notifyListeners();
  }
}

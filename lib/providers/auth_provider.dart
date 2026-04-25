import 'package:flutter/material.dart';
import '../services/api_service.dart';

enum AuthState { idle, loading, success, error }

class AuthProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  AuthState _state = AuthState.idle;
  String _errorMessage = '';

  AuthState get state => _state;
  String get errorMessage => _errorMessage;

  Future<bool> register(String name, String email, String password) async {
    _state = AuthState.loading;
    _errorMessage = '';
    notifyListeners();
    try {
      await _apiService.register(name, email, password);
      _state = AuthState.success;
      notifyListeners();
      return true;
    } catch (e) {
      _state = AuthState.error;
      _errorMessage = 'Register gagal. Coba lagi.';
      notifyListeners();
      return false;
    }
  }

  Future<bool> login(String email, String password) async {
    _state = AuthState.loading;
    _errorMessage = '';
    notifyListeners();
    try {
      await _apiService.login(email, password);
      _state = AuthState.success;
      notifyListeners();
      return true;
    } catch (e) {
      _state = AuthState.error;
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    await _apiService.deleteToken();
    _state = AuthState.idle;
    notifyListeners();
  }

  void resetState() {
    _state = AuthState.idle;
    _errorMessage = '';
    notifyListeners();
  }
}
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import '../services/api_service.dart';

class AuthProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  User? _user;
  bool _isLoading = false;
  String? _error;

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _user != null;

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String? error) {
    _error = error;
    notifyListeners();
  }

  // Check if user is already logged in
  Future<void> checkAuthStatus() async {
    _setLoading(true);
    try {
      final token = await _apiService.getToken();
      if (token != null) {
        // Check if token is still valid
        final isValid = await _apiService.isTokenValid();
        if (isValid) {
          // Add timeout to prevent hanging
          final response = await _apiService.getProfile().timeout(
            const Duration(seconds: 5),
            onTimeout: () {
              throw Exception('Connection timeout');
            },
          );
          if (response['success']) {
            _user = User.fromJson(response['data']['user']);
          } else {
            await _apiService.removeToken();
          }
        } else {
          // Token expired, remove it
          await _apiService.removeToken();
        }
      }
    } catch (e) {
      // If there's any error (including timeout), just continue without auth
      await _apiService.removeToken();
    } finally {
      _setLoading(false);
    }
  }

  // Register user
  Future<bool> register({
    required String fullName,
    required String lastName,
    required String email,
    required String password,
    required String passwordConfirmation,
    required String passengerType,
  }) async {
    _setLoading(true);
    _setError(null);

    try {
      final response = await _apiService.register(
        fullName: fullName,
        lastName: lastName,
        email: email,
        password: password,
        passwordConfirmation: passwordConfirmation,
        passengerType: passengerType,
      );

      if (response['success']) {
        _user = User.fromJson(response['data']['user']);
        _setLoading(false);
        return true;
      } else {
        _setError(response['message'] ?? 'Registration failed');
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setError('Network error: ${e.toString()}');
      _setLoading(false);
      return false;
    }
  }

  // Login user
  Future<bool> login({
    required String email,
    required String password,
    bool rememberMe = false,
  }) async {
    _setLoading(true);
    _setError(null);

    try {
      final response = await _apiService.login(
        email: email,
        password: password,
        rememberMe: rememberMe,
      );

      if (response['success'] == true) {
        _user = User.fromJson(response['data']['user']);
        _setLoading(false);
        return true;
      } else {
        _setError(response['message'] ?? 'Login failed');
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setError('Network error: ${e.toString()}');
      _setLoading(false);
      return false;
    }
  }

  // Logout user
  Future<void> logout() async {
    _setLoading(true);
    try {
      await _apiService.logout();

      // Clear saved credentials on logout
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('saved_email');
      await prefs.remove('saved_password');
      await prefs.setBool('remember_credentials', false);
    } catch (e) {
      // Even if logout fails on server, clear local data
    } finally {
      _user = null;
      _setLoading(false);
    }
  }

  // Send password reset email
  Future<bool> sendPasswordResetEmail({required String email}) async {
    _setLoading(true);
    _setError(null);

    try {
      final response = await _apiService.sendPasswordResetEmail(email: email);

      if (response['success']) {
        _setLoading(false);
        return true;
      } else {
        _setError(response['message'] ?? 'Failed to send reset email');
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setError('Network error: ${e.toString()}');
      _setLoading(false);
      return false;
    }
  }

  Future<bool> updateProfile({
    String? fullName,
    String? lastName,
    String? email,
    String? passengerType,
  }) async {
    _setLoading(true);
    _setError(null);

    try {
      final response = await _apiService.updateProfile(
        fullName: fullName,
        lastName: lastName,
        email: email,
        passengerType: passengerType,
      );

      if (response['success']) {
        _user = User.fromJson(response['data']['user']);
        _setLoading(false);
        return true;
      } else {
        _setError(response['message'] ?? 'Update failed');
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setError('Network error: ${e.toString()}');
      _setLoading(false);
      return false;
    }
  }
}

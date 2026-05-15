import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/fare_matrix.dart';
import '../models/search_history.dart';

class ApiService {
  static const String baseUrl = 'http://10.0.2.2:8000/api';
  static const Duration timeout = Duration(seconds: 10);

  // Get stored token
  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  // Save token with remember me option
  Future<void> saveToken(String token, {bool rememberMe = false}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
    await prefs.setBool('remember_me', rememberMe);

    // If remember me is enabled, save the token with a longer expiration
    if (rememberMe) {
      final expirationTime = DateTime.now().add(const Duration(days: 30));
      await prefs.setString(
        'token_expiration',
        expirationTime.toIso8601String(),
      );
    } else {
      // For regular login, set shorter expiration
      final expirationTime = DateTime.now().add(const Duration(days: 1));
      await prefs.setString(
        'token_expiration',
        expirationTime.toIso8601String(),
      );
    }
  }

  // Check if token is still valid
  Future<bool> isTokenValid() async {
    final prefs = await SharedPreferences.getInstance();
    final expirationString = prefs.getString('token_expiration');

    if (expirationString == null) return false;

    final expirationTime = DateTime.parse(expirationString);
    return DateTime.now().isBefore(expirationTime);
  }

  // Get remember me status
  Future<bool> getRememberMeStatus() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('remember_me') ?? false;
  }

  // Remove token and related data
  Future<void> removeToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
    await prefs.remove('remember_me');
    await prefs.remove('token_expiration');
  }

  // Get headers with auth token
  Future<Map<String, String>> getHeaders() async {
    final token = await getToken();
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  // Register user
  Future<Map<String, dynamic>> register({
    required String fullName,
    required String lastName,
    required String email,
    required String password,
    required String passwordConfirmation,
    required String passengerType,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/register'),
      headers: await getHeaders(),
      body: jsonEncode({
        'full_name': fullName,
        'last_name': lastName,
        'email': email,
        'password': password,
        'password_confirmation': passwordConfirmation,
        'passenger_type': passengerType,
      }),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 201 && data['success']) {
      await saveToken(data['data']['token'], rememberMe: false);
    }

    return data;
  }

  // Login user
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
    bool rememberMe = false,
  }) async {
    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/login'),
            headers: await getHeaders(),
            body: jsonEncode({
              'email': email,
              'password': password,
              'remember_me': rememberMe,
            }),
          )
          .timeout(timeout);

      if (response.statusCode != 200) {
        return {
          'success': false,
          'message': 'HTTP ${response.statusCode}: ${response.reasonPhrase}',
        };
      }

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success'] == true) {
        await saveToken(data['data']['token'], rememberMe: rememberMe);
      }

      return data;
    } catch (e) {
      return {'success': false, 'message': 'Network error: ${e.toString()}'};
    }
  }

  // Logout user
  Future<Map<String, dynamic>> logout() async {
    final response = await http.post(
      Uri.parse('$baseUrl/logout'),
      headers: await getHeaders(),
    );

    if (response.statusCode == 200) {
      await removeToken();
    }

    return jsonDecode(response.body);
  }

  // Get user profile
  Future<Map<String, dynamic>> getProfile() async {
    final response = await http
        .get(Uri.parse('$baseUrl/profile'), headers: await getHeaders())
        .timeout(timeout);

    return jsonDecode(response.body);
  }

  // Update user profile
  Future<Map<String, dynamic>> updateProfile({
    String? fullName,
    String? lastName,
    String? email,
    String? passengerType,
  }) async {
    final body = <String, dynamic>{};
    if (fullName != null) body['full_name'] = fullName;
    if (lastName != null) body['last_name'] = lastName;
    if (email != null) body['email'] = email;
    if (passengerType != null) body['passenger_type'] = passengerType;

    final response = await http.put(
      Uri.parse('$baseUrl/profile'),
      headers: await getHeaders(),
      body: jsonEncode(body),
    );

    return jsonDecode(response.body);
  }

  // Get all fares
  Future<List<FareMatrix>> getFares() async {
    final response = await http.get(
      Uri.parse('$baseUrl/fares'),
      headers: await getHeaders(),
    );

    final data = jsonDecode(response.body);

    if (data['success']) {
      return (data['data'] as List)
          .map((json) => FareMatrix.fromJson(json))
          .toList();
    }

    throw Exception('Failed to load fares');
  }

  // Search fares
  Future<FareMatrix> searchFares({
    required String origin,
    required String destination,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/fares/search'),
      headers: await getHeaders(),
      body: jsonEncode({'origin': origin, 'destination': destination}),
    );

    final data = jsonDecode(response.body);

    if (data['success']) {
      return FareMatrix.fromJson(data['data']);
    }

    throw Exception(data['message'] ?? 'Failed to search fares');
  }

  // Get discounted fare for authenticated user
  Future<Map<String, dynamic>> getDiscountedFare({
    required String origin,
    required String destination,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/fares/discounted'),
      headers: await getHeaders(),
      body: jsonEncode({'origin': origin, 'destination': destination}),
    );

    final data = jsonDecode(response.body);

    if (data['success']) {
      return data['data'];
    }

    throw Exception(data['message'] ?? 'Failed to get discounted fare');
  }

  // Get routes
  Future<Map<String, dynamic>> getRoutes() async {
    final response = await http.get(
      Uri.parse('$baseUrl/routes'),
      headers: await getHeaders(),
    );

    final data = jsonDecode(response.body);

    if (data['success']) {
      return data['data'];
    }

    throw Exception('Failed to load routes');
  }

  // Get search history
  Future<List<SearchHistory>> getSearchHistory() async {
    final response = await http.get(
      Uri.parse('$baseUrl/search-history'),
      headers: await getHeaders(),
    );

    final data = jsonDecode(response.body);

    if (data['success']) {
      return (data['data'] as List)
          .map((json) => SearchHistory.fromJson(json))
          .toList();
    }

    throw Exception('Failed to load search history');
  }

  // Calculate fare
  Future<Map<String, dynamic>> calculateFare({
    required double regularFare,
    required String passengerType,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/calculate-fare'),
      headers: await getHeaders(),
      body: jsonEncode({
        'regular_fare': regularFare,
        'passenger_type': passengerType,
      }),
    );

    final data = jsonDecode(response.body);

    if (data['success']) {
      return data['data'];
    }

    throw Exception('Failed to calculate fare');
  }

  // Send password reset email
  Future<Map<String, dynamic>> sendPasswordResetEmail({
    required String email,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/forgot-password'),
      headers: await getHeaders(),
      body: jsonEncode({'email': email}),
    );

    final data = jsonDecode(response.body);
    return data;
  }

  // Clear search history
  Future<bool> clearSearchHistory() async {
    final response = await http.delete(
      Uri.parse('$baseUrl/search-history'),
      headers: await getHeaders(),
    );

    final data = jsonDecode(response.body);
    return data['success'] ?? false;
  }
}

import 'package:flutter/foundation.dart';
import '../models/fare_matrix.dart';
import '../models/search_history.dart';
import '../services/api_service.dart';

class FareProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<FareMatrix> _fares = [];
  List<SearchHistory> _searchHistory = [];
  List<String> _origins = [];
  List<String> _destinations = [];

  bool _isLoading = false;
  String? _error;

  List<FareMatrix> get fares => _fares;
  List<SearchHistory> get searchHistory => _searchHistory;
  List<String> get origins => _origins;
  List<String> get destinations => _destinations;
  bool get isLoading => _isLoading;
  String? get error => _error;

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String? error) {
    _error = error;
    notifyListeners();
  }

  // Load all fares
  Future<void> loadFares() async {
    _setLoading(true);
    _setError(null);

    try {
      _fares = await _apiService.getFares();
      _setLoading(false);
    } catch (e) {
      _setError('Failed to load fares: ${e.toString()}');
      _setLoading(false);
    }
  }

  // Load routes (origins and destinations)
  Future<void> loadRoutes() async {
    _setLoading(true);
    _setError(null);

    try {
      final routesData = await _apiService.getRoutes();
      _origins = List<String>.from(routesData['origins']);
      _destinations = List<String>.from(routesData['destinations']);
      _setLoading(false);
    } catch (e) {
      _setError('Failed to load routes: ${e.toString()}');
      _setLoading(false);
    }
  }

  // Search fares
  Future<FareMatrix?> searchFares({
    required String origin,
    required String destination,
  }) async {
    _setLoading(true);
    _setError(null);

    try {
      final fare = await _apiService.searchFares(
        origin: origin,
        destination: destination,
      );
      _setLoading(false);
      return fare;
    } catch (e) {
      _setError('Route not found');
      _setLoading(false);
      return null;
    }
  }

  // Get discounted fare for authenticated user
  Future<Map<String, dynamic>?> getDiscountedFare({
    required String origin,
    required String destination,
  }) async {
    _setLoading(true);
    _setError(null);

    try {
      final fareData = await _apiService.getDiscountedFare(
        origin: origin,
        destination: destination,
      );
      _setLoading(false);

      // Refresh search history after getting discounted fare
      loadSearchHistory();

      return fareData;
    } catch (e) {
      _setError('Failed to get discounted fare: ${e.toString()}');
      _setLoading(false);
      return null;
    }
  }

  // Load search history
  Future<void> loadSearchHistory() async {
    try {
      _searchHistory = await _apiService.getSearchHistory();
      notifyListeners();
    } catch (e) {
      // Don't show error for search history as it's not critical
      _searchHistory = [];
    }
  }

  // Calculate fare
  Future<Map<String, dynamic>?> calculateFare({
    required double regularFare,
    required String passengerType,
  }) async {
    try {
      return await _apiService.calculateFare(
        regularFare: regularFare,
        passengerType: passengerType,
      );
    } catch (e) {
      _setError('Failed to calculate fare: ${e.toString()}');
      return null;
    }
  }

  // Get destinations for a specific origin
  List<String> getDestinationsForOrigin(String origin) {
    return _fares
        .where((fare) => fare.origin == origin)
        .map((fare) => fare.destination)
        .toSet()
        .toList();
  }

  // Get origins for a specific destination
  List<String> getOriginsForDestination(String destination) {
    return _fares
        .where((fare) => fare.destination == destination)
        .map((fare) => fare.origin)
        .toSet()
        .toList();
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  // Clear search history
  Future<bool> clearSearchHistory() async {
    _setLoading(true);
    _setError(null);

    try {
      final success = await _apiService.clearSearchHistory();
      if (success) {
        _searchHistory = [];
        notifyListeners();
      }
      _setLoading(false);
      return success;
    } catch (e) {
      _setError('Failed to clear search history: ${e.toString()}');
      _setLoading(false);
      return false;
    }
  }
}

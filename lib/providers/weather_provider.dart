import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../services/weather_service.dart';

/// Weather state management using Provider pattern
/// Handles weather data fetching and UI state updates
class WeatherProvider with ChangeNotifier {
  final WeatherService _weatherService = WeatherService();
  
  Weather? _currentWeather;
  bool _isLoading = false;
  String? _error;
  List<String> _searchResults = [];

  // Getters for accessing state
  Weather? get currentWeather => _currentWeather;
  bool get isLoading => _isLoading;
  String? get error => _error;
  List<String> get searchResults => _searchResults;

  /// Loads initial weather data for default location
  Future<void> loadInitialWeather() async {
    _setLoading(true);
    try {
      _currentWeather = await _weatherService.getCurrentWeather();
      _error = null;
    } catch (e) {
      _error = 'Failed to load weather data: ${e.toString()}';
    } finally {
      _setLoading(false);
    }
  }

  /// Fetches weather data for specified city
  /// Updates current weather and notifies listeners
  Future<void> getWeatherForCity(String city) async {
    if (city.trim().isEmpty) return;
    
    _setLoading(true);
    try {
      _currentWeather = await _weatherService.getWeatherByCity(city);
      _error = null;
    } catch (e) {
      _error = 'Failed to get weather for $city: ${e.toString()}';
    } finally {
      _setLoading(false);
    }
  }

  /// Searches for cities matching the query
  /// Updates search results for autocomplete
  Future<void> searchCities(String query) async {
    try {
      _searchResults = await _weatherService.searchCities(query);
      notifyListeners();
    } catch (e) {
      _searchResults = [];
      notifyListeners();
    }
  }

  /// Clears search results
  void clearSearch() {
    _searchResults = [];
    notifyListeners();
  }

  /// Sets loading state and notifies listeners
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  /// Clears any existing error messages
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
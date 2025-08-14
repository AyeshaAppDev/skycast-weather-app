import 'dart:convert';
import 'dart:math';
import '../models/weather_model.dart';

/// Weather service handling API calls and data fetching
/// Uses mock data for demonstration, easily replaceable with real API
class WeatherService {
  static const String _baseUrl = 'https://dummyjson.com';
  
  /// List of sample cities for demonstration
  static const List<String> _sampleCities = [
    'New York', 'London', 'Tokyo', 'Paris', 'Sydney',
    'Mumbai', 'Cairo', 'Moscow', 'Berlin', 'Toronto'
  ];
  
  /// Weather conditions with corresponding descriptions
  static const List<Map<String, String>> _weatherConditions = [
    {'condition': 'Sunny', 'description': 'Clear sunny day'},
    {'condition': 'Cloudy', 'description': 'Partly cloudy'},
    {'condition': 'Rainy', 'description': 'Light rain showers'},
    {'condition': 'Stormy', 'description': 'Thunderstorms expected'},
    {'condition': 'Snowy', 'description': 'Snow falling'},
  ];

  /// Fetches weather data for specified city
  /// Returns mock data simulating real API response
  Future<Weather> getWeatherByCity(String city) async {
    // Simulate API delay
    await Future.delayed(const Duration(milliseconds: 800));
    
    // Generate mock weather data
    final random = Random();
    final weatherCondition = _weatherConditions[random.nextInt(_weatherConditions.length)];
    
    return Weather(
      location: city.isNotEmpty ? city : _sampleCities[random.nextInt(_sampleCities.length)],
      temperature: 15 + random.nextInt(25).toDouble(), // 15-40°C
      condition: weatherCondition['condition']!,
      description: weatherCondition['description']!,
      humidity: 30 + random.nextInt(50), // 30-80%
      windSpeed: 5 + random.nextInt(15).toDouble(), // 5-20 km/h
      icon: weatherCondition['condition']!.toLowerCase(),
    );
  }

  /// Fetches current weather for default location
  /// Used for initial app load
  Future<Weather> getCurrentWeather() async {
    return getWeatherByCity('New York');
  }

  /// Searches for cities matching the query
  /// Returns list of matching city names
  Future<List<String>> searchCities(String query) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    if (query.isEmpty) return [];
    
    return _sampleCities
        .where((city) => city.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }
}
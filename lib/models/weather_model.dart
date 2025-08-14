/// Weather data model representing weather information for a location
/// Contains all necessary weather parameters for display
class Weather {
  final String location;
  final double temperature;
  final String condition;
  final String description;
  final int humidity;
  final double windSpeed;
  final String icon;

  Weather({
    required this.location,
    required this.temperature,
    required this.condition,
    required this.description,
    required this.humidity,
    required this.windSpeed,
    required this.icon,
  });

  /// Creates Weather object from JSON data
  /// Handles API response parsing with fallback values
  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      location: json['location'] ?? 'Unknown',
      temperature: (json['temperature'] ?? 0).toDouble(),
      condition: json['condition'] ?? 'Clear',
      description: json['description'] ?? 'No description',
      humidity: json['humidity'] ?? 0,
      windSpeed: (json['windSpeed'] ?? 0).toDouble(),
      icon: json['icon'] ?? 'sunny',
    );
  }

  /// Converts Weather object to JSON format
  /// Useful for caching or API requests
  Map<String, dynamic> toJson() {
    return {
      'location': location,
      'temperature': temperature,
      'condition': condition,
      'description': description,
      'humidity': humidity,
      'windSpeed': windSpeed,
      'icon': icon,
    };
  }
}
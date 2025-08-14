import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import '../widgets/weather_card.dart';
import '../widgets/search_bar_widget.dart';
import 'weather_details_screen.dart';

/// Main home screen displaying current weather and search functionality
/// Provides navigation to detailed weather view
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        title: const Text(
          'SkyCast',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Consumer<WeatherProvider>(
        builder: (context, weatherProvider, child) {
          return RefreshIndicator(
            onRefresh: () => weatherProvider.loadInitialWeather(),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Search Bar
                  const SearchBarWidget(),
                  const SizedBox(height: 24),
                  
                  // Weather Content
                  if (weatherProvider.isLoading)
                    _buildLoadingWidget()
                  else if (weatherProvider.error != null)
                    _buildErrorWidget(context, weatherProvider)
                  else if (weatherProvider.currentWeather != null)
                    _buildWeatherContent(context, weatherProvider)
                  else
                    _buildEmptyState(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  /// Builds loading indicator widget
  Widget _buildLoadingWidget() {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(40),
        child: CircularProgressIndicator(),
      ),
    );
  }

  /// Builds error display widget with retry option
  Widget _buildErrorWidget(BuildContext context, WeatherProvider provider) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(
              Icons.error_outline,
              size: 48,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 16),
            Text(
              'Oops! Something went wrong',
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              provider.error!,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => provider.loadInitialWeather(),
              child: const Text('Try Again'),
            ),
          ],
        ),
      ),
    );
  }

  /// Builds main weather content with current weather card
  Widget _buildWeatherContent(BuildContext context, WeatherProvider provider) {
    return Column(
      children: [
        // Current Weather Card
        GestureDetector(
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const WeatherDetailsScreen(),
              ),
            );
          },
          child: WeatherCard(weather: provider.currentWeather!),
        ),
        const SizedBox(height: 16),
        
        // Tap for details hint
        Text(
          'Tap the card for detailed weather information',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  /// Builds empty state when no weather data is available
  Widget _buildEmptyState() {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(40),
        child: Column(
          children: [
            Icon(
              Icons.cloud_off,
              size: 48,
              color: Colors.grey,
            ),
            SizedBox(height: 16),
            Text(
              'No weather data available',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
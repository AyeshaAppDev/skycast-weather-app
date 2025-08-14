import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';

/// Custom search bar widget with autocomplete functionality
/// Allows users to search for cities and get weather data
class SearchBarWidget extends StatefulWidget {
  const SearchBarWidget({super.key});

  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  bool _showSuggestions = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  /// Handles focus changes to show/hide suggestions
  void _onFocusChange() {
    setState(() {
      _showSuggestions = _focusNode.hasFocus && _controller.text.isNotEmpty;
    });
  }

  /// Handles text changes and triggers city search
  void _onTextChanged(String value) {
    final weatherProvider = Provider.of<WeatherProvider>(context, listen: false);
    
    if (value.isNotEmpty) {
      weatherProvider.searchCities(value);
      setState(() {
        _showSuggestions = true;
      });
    } else {
      weatherProvider.clearSearch();
      setState(() {
        _showSuggestions = false;
      });
    }
  }

  /// Handles city selection from suggestions
  void _onCitySelected(String city) {
    _controller.text = city;
    _focusNode.unfocus();
    setState(() {
      _showSuggestions = false;
    });
    
    final weatherProvider = Provider.of<WeatherProvider>(context, listen: false);
    weatherProvider.getWeatherForCity(city);
    weatherProvider.clearSearch();
  }

  /// Handles search submission
  void _onSearchSubmitted(String value) {
    if (value.trim().isNotEmpty) {
      _focusNode.unfocus();
      setState(() {
        _showSuggestions = false;
      });
      
      final weatherProvider = Provider.of<WeatherProvider>(context, listen: false);
      weatherProvider.getWeatherForCity(value.trim());
      weatherProvider.clearSearch();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Search Input Field
        Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: TextField(
            controller: _controller,
            focusNode: _focusNode,
            onChanged: _onTextChanged,
            onSubmitted: _onSearchSubmitted,
            decoration: InputDecoration(
              hintText: 'Search for a city...',
              prefixIcon: Icon(
                Icons.search,
                color: Theme.of(context).colorScheme.primary,
              ),
              suffixIcon: _controller.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _controller.clear();
                        _onTextChanged('');
                      },
                    )
                  : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: Theme.of(context).colorScheme.surface,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
          ),
        ),
        
        // Search Suggestions
        if (_showSuggestions)
          Consumer<WeatherProvider>(
            builder: (context, weatherProvider, child) {
              if (weatherProvider.searchResults.isEmpty) {
                return const SizedBox.shrink();
              }
              
              return Container(
                margin: const EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: weatherProvider.searchResults.length,
                  itemBuilder: (context, index) {
                    final city = weatherProvider.searchResults[index];
                    return ListTile(
                      leading: Icon(
                        Icons.location_city,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      title: Text(city),
                      onTap: () => _onCitySelected(city),
                      dense: true,
                    );
                  },
                ),
              );
            },
          ),
      ],
    );
  }
}
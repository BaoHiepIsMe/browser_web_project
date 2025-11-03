import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';

class SearchHelper {
  /// Fetch search suggestions from Google
  static Future<List<String>> fetchGoogleSuggestions(String query) async {
    if (query.isEmpty) return [];

    try {
      final url = Uri.parse(
        'https://suggestqueries.google.com/complete/search?client=firefox&q=${Uri.encodeComponent(query)}',
      );

      final response = await http.get(url).timeout(
        const Duration(seconds: 3),
        onTimeout: () => http.Response('[]', 408),
      );

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        if (decoded is List && decoded.length > 1 && decoded[1] is List) {
          return List<String>.from(decoded[1]).take(8).toList();
        }
      }
    } catch (e) {
      debugPrint('Error fetching suggestions: $e');
    }

    return [];
  }

  /// Build search URL based on search engine
  static String buildSearchUrl(String query, String searchEngine) {
    final encodedQuery = Uri.encodeComponent(query);
    
    switch (searchEngine.toLowerCase()) {
      case 'google':
        return 'https://www.google.com/search?q=$encodedQuery';
      case 'bing':
        return 'https://www.bing.com/search?q=$encodedQuery';
      case 'duckduckgo':
        return 'https://duckduckgo.com/?q=$encodedQuery';
      case 'yahoo':
        return 'https://search.yahoo.com/search?p=$encodedQuery';
      default:
        return 'https://www.google.com/search?q=$encodedQuery';
    }
  }

  /// Check if input is a valid URL
  static bool isValidUrl(String input) {
    if (input.isEmpty) return false;

    // Check if it's already a URL with protocol
    if (input.startsWith('http://') || input.startsWith('https://')) {
      return Uri.tryParse(input) != null;
    }

    // Check if it looks like a domain
    if (input.contains('.') && !input.contains(' ')) {
      final withProtocol = 'https://$input';
      return Uri.tryParse(withProtocol) != null;
    }

    return false;
  }

  /// Convert input to proper URL
  static String formatUrl(String input) {
    if (input.isEmpty) return '';

    // Already has protocol
    if (input.startsWith('http://') || input.startsWith('https://')) {
      return input;
    }

    // Add https:// if it looks like a URL
    if (input.contains('.') && !input.contains(' ')) {
      return 'https://$input';
    }

    return input;
  }

  /// Get URL or search URL from input
  static String getNavigationUrl(String input, String searchEngine) {
    if (input.isEmpty) return '';

    if (isValidUrl(input)) {
      return formatUrl(input);
    }

    // It's a search query
    return buildSearchUrl(input, searchEngine);
  }
}

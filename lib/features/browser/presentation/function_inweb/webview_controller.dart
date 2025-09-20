import 'dart:convert';
import 'package:http/http.dart' as http;

Future<List<String>> fetchGoogleSuggestions(String query) async {
  final url = Uri.parse(
    'https://suggestqueries.google.com/complete/search?client=firefox&q=$query',
  );
  final response = await http.get(url);
  if (response.statusCode == 200) {
    final List<dynamic> data = json.decode(response.body);
    return List<String>.from(data[1]);
  }
  return [];
}

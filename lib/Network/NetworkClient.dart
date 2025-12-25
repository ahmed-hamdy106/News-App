import 'dart:convert';
import 'package:http/http.dart' as http;

class NetworkClient {
  final String apiKey = 'e2c62ac48ba040d0a383dc3ff178e46a';
  final String baseUrl = 'https://newsapi.org/v2';

  Future<List<dynamic>> fetchNewsByCategory(String category) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/top-headlines?category=$category&apiKey=$apiKey'),
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> jsonData = json.decode(response.body);
        return jsonData['articles'];
      } else {
        throw Exception("Failed to load news");
      }
    } catch (error) {
      print(error);
      throw Exception("Failed to load news");
    }
  }
}

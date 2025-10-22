import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {

  static const String baseUrl = 'http://127.0.0.1:8000/api/petlisting';


  Future<Map<String, dynamic>> testConnection() async {
    try {
      final response = await http.get(
        Uri.parse('http://127.0.0.1:8000/api/test'),
      );
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to connect: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }


  Future<List<dynamic>> getPetListings() async {
    try {
      final response = await http.get(
        Uri.parse(baseUrl),
        headers: _getHeaders(),
      );

      print('GET $baseUrl');
      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        // Handle both array and object responses
        if (data is List) {
          return data;
        } else if (data is Map && data.containsKey('data')) {
          return data['data'];
        } else if (data is Map && data.containsKey('pets')) {
          return data['pets'];
        } else {
          return [data];
        }
      } else {
        throw Exception(
          'Failed to load pets: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      print('Error in getPetListings: $e');
      throw Exception('Network error: $e');
    }
  }

  Future<Map<String, dynamic>> getPet(int id) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/$id'),
        headers: _getHeaders(),
      );

      print('GET $baseUrl/$id');
      print('Response status: ${response.statusCode}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        // Handle both direct object and wrapped response
        if (data is Map && data.containsKey('data')) {
          return data['data'];
        }
        return data;
      } else {
        throw Exception('Failed to load pet: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in getPet: $e');
      throw Exception('Network error: $e');
    }
  }


  Future<Map<String, dynamic>> createPet(Map<String, dynamic> petData) async {
    try {
      print('POST $baseUrl');
      print('Data: $petData');

      final response = await http.post(
        Uri.parse(baseUrl),
        headers: _getHeaders(),
        body: jsonEncode(petData),
      );

      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body);
      } else {
        try {
          final errorData = jsonDecode(response.body);
          if (errorData is Map && errorData.containsKey('message')) {
            throw Exception('Failed to create pet: ${errorData['message']}');
          }
        } catch (_) {}
        throw Exception(
          'Failed to create pet: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      print('Error in createPet: $e');
      rethrow;
    }
  }


  Future<Map<String, dynamic>> updatePet(
    int id,
    Map<String, dynamic> petData,
  ) async {
    try {
      print('PUT $baseUrl/$id');
      print('Data: $petData');

      final response = await http.put(
        Uri.parse('$baseUrl/$id'),
        headers: _getHeaders(),
        body: jsonEncode(petData),
      );

      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        try {
          final errorData = jsonDecode(response.body);
          if (errorData is Map && errorData.containsKey('message')) {
            throw Exception('Failed to update pet: ${errorData['message']}');
          }
        } catch (_) {}
        throw Exception(
          'Failed to update pet: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      print('Error in updatePet: $e');
      rethrow;
    }
  }


  Future<void> deletePet(int id) async {
    try {
      print('DELETE $baseUrl/$id');

      final response = await http.delete(
        Uri.parse('$baseUrl/$id'),
        headers: _getHeaders(),
      );

      print('Response status: ${response.statusCode}');

      if (response.statusCode != 200 &&
          response.statusCode != 204 &&
          response.statusCode != 202) {
        throw Exception(
          'Failed to delete pet: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      print('Error in deletePet: $e');
      rethrow;
    }
  }

  Map<String, String> _getHeaders() {
    return {'Content-Type': 'application/json', 'Accept': 'application/json'};
  }
}

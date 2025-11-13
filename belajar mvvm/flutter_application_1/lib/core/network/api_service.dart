import 'dart:convert';
import 'package:http/http.dart' as http;
import 'endpoints.dart';

class ApiService {
  Future<dynamic> get(String endpoint) async {
    final url = Uri.parse('${Endpoints.baseUrl}$endpoint');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load data');
    }
  }
}

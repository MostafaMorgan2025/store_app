import 'dart:convert';
import 'package:http/http.dart' as http;

class Api {
  // -------------------- GET --------------------
  Future<List<dynamic>> get({
    required String url,
    String? token,
  }) async {
    final headers = <String, String>{};
    if (token != null) headers['Authorization'] = 'Bearer $token';

    final response = await http.get(Uri.parse(url), headers: headers);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data is List) return data;
      throw Exception('Expected a List but got ${data.runtimeType}');
    } else {
      throw Exception('GET failed: ${response.statusCode}, body: ${response.body}');
    }
  }

  // -------------------- POST --------------------
  Future<Map<String, dynamic>> post({
    required String url,
    required Map<String, dynamic> body,
    String? token,
  }) async {
    final headers = <String, String>{'Content-Type': 'application/json'};
    if (token != null) headers['Authorization'] = 'Bearer $token';

    final response = await http.post(
      Uri.parse(url),
      body: jsonEncode(body),
      headers: headers,
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    } else {
      throw Exception('POST failed: ${response.statusCode}, body: ${response.body}');
    }
  }

  // -------------------- PUT --------------------
  Future<Map<String, dynamic>> put({
    required String url,
    required Map<String, dynamic> body,
    String? token,
  }) async {
    final headers = <String, String>{'Content-Type': 'application/json'};
    if (token != null) headers['Authorization'] = 'Bearer $token';

    final response = await http.put(
      Uri.parse(url),
      body: jsonEncode(body),
      headers: headers,
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    } else {
      throw Exception('PUT failed: ${response.statusCode}, body: ${response.body}');
    }
  }
}
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/constants/api_urls.dart';

class ApiService {

  // ✅ LOGIN API
  Future<dynamic> loginUser(Map<String, dynamic> body) async {
    final response = await http.post(
      Uri.parse(ApiUrls.login),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(body),
    );

    print("LOGIN RESPONSE: ${response.body}");
    return jsonDecode(response.body);
  }

  // ✅ REGISTER API (ADDED THIS)
  Future<dynamic> registerUser(Map<String, dynamic> body) async {
    final response = await http.post(
      Uri.parse(ApiUrls.register),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(body),
    );

    print("REGISTER RESPONSE: ${response.body}");
    return jsonDecode(response.body);
  }
}
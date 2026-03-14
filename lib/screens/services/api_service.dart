// TODO Implement this library.


import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // ⚠️ Remplace par ton IP locale si besoin
  static const String baseUrl = "http://192.168.1.65";

  String? token;

  // 🔐 LOGIN
  Future<bool> login(String email, String password) async {
    final url = Uri.parse("$baseUrl/auth/login?email=$email&password=$password");

    final response = await http.post(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      token = data["access_token"];

      return true;
    } else {
      return false;
    }
  }

  // 🧑 REGISTER
  Future<bool> register(String email, String password) async {
    final url = Uri.parse("$baseUrl/user/register?email=$email&password=$password");

    final response = await http.post(url);

    return response.statusCode == 200;
  }

  // 👤 GET USER
  Future<Map<String, dynamic>?> getMe() async {
    final url = Uri.parse("$baseUrl/user/me");

    final response = await http.get(
      url,
      headers: {
        "Authorization": "Bearer $token",
      },
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    return null;
  }
}
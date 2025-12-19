import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api.dart';

class AuthService {

  // =====================
  // LOGIN
  // =====================
  static Future<Map<String, dynamic>?> login(
      String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('${ApiConfig.baseUrl}/login'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      print('STATUS CODE: ${response.statusCode}');
      print('RESPONSE BODY: ${response.body}');

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final data = jsonDecode(response.body);

        // FORMAT BARU
        if (data['user'] != null) {
          return data['user'];
        }

        // FORMAT LAMA (fallback)
        if (data['role'] != null) {
          return data;
        }
      }
    } catch (e) {
      print('Login error: $e');
    }

    return null;
  }


  // =====================
  // REGISTER
  // =====================
  static Future<bool> register(
      String nama, String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('${ApiConfig.baseUrl}/register'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'nama': nama,
          'email': email,
          'password': password,
        }),
      );

      return response.statusCode == 200;
    } catch (e) {
      print('Register error: $e');
      return false;
    }
  }
}

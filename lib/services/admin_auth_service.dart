import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AdminAuthService {
  static const String base = "http://192.168.1.5:5000/api/auth";
  static const String _tokenKey = "admin_token";

  static Future<bool> login(String email, String password) async {
    try {
      final uri = Uri.parse("$base/login");

      final res = await http.post(
        uri,
        headers: const {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "email": email.trim().toLowerCase(),  
          "password": password.trim(),
        }),
      );

      print("LOGIN STATUS: ${res.statusCode}");
      print("LOGIN BODY: ${res.body}");

      if (res.statusCode != 200) return false;

      final data = jsonDecode(res.body);

      if (!data.containsKey("token")) {
        print("❌ TOKEN NOT FOUND");
        return false;
      }

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_tokenKey, data["token"]);

      return true;
    } catch (e) {
      print("LOGIN ERROR: $e");
      return false;
    }
  }

  static Future<bool> register(
    String name,
    String email,
    String password,
  ) async {
    try {
      final uri = Uri.parse("$base/register");

      final res = await http.post(
        uri,
        headers: const {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "name": name.trim(),
          "email": email.trim().toLowerCase(),
          "password": password.trim(),
        }),
      );

      print("REGISTER STATUS: ${res.statusCode}");
      print("REGISTER BODY: ${res.body}");

      return res.statusCode == 200 || res.statusCode == 201;
    } catch (e) {
      print("REGISTER ERROR: $e");
      return false;
    }
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(_tokenKey);
  }
}
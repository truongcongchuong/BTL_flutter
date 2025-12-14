import 'dart:convert';
import 'package:frontend/models/user_model.dart';
import 'package:http/http.dart' as http;
import 'package:frontend/config/app_config.dart';

class LoginService {
  final String baseUrl = 'http://localhost:8080';

  Future<(bool success, dynamic response)> login(String account, String password) async {
    final url = Uri.parse('$baseUrl/Login');
    try {
      final response = await http.post(
        url,
        headers: headers,
        body: jsonEncode({
          'account': account,
          'password': password,
        }),
      );

      if (response.statusCode == 200) {
        // parse token or user data
        final Map<String, dynamic> jsonData = jsonDecode(response.body);
        print('Login success: ${response.body}');
        return (true,jsonData);
      } else {
        print('Login failed: ${response.body}');
        return (false,null);
      }
    } catch (e) {
      print('Error connecting to server: $e');
      return (false, null);
    }
  }

  Future<(bool success, dynamic response)> register(UserModel user) async {
    final url = Uri.parse('$baseUrl/Register');
    try {
      final response = await http.post(
        url,
        headers: headers,
        body: jsonEncode(user.toJson()),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = jsonDecode(response.body);
        print('Registration success: ${response.body}');
        return (true, jsonData);
      } else {
        print('Registration failed: ${response.body}');
        return (false, null);
      }
    } catch (e) {
      print('Error connecting to server: $e');
      return (false, null);
    }
  }
}

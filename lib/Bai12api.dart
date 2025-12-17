import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  // Đăng nhập
  Future<Map<String, dynamic>?> login(
      String username, String password) async {
    final url = Uri.parse('https://dummyjson.com/auth/login');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'username': username,
          'password': password,
        }),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
    } catch (e) {
      print(e);
    }
    return null;
  }

  // Lấy profile
  Future<Map<String, dynamic>?> fetchUserProfile(String token) async {
    final url = Uri.parse('https://dummyjson.com/auth/me');

    try {
      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
    } catch (e) {
      print(e);
    }
    return null;
  }
}

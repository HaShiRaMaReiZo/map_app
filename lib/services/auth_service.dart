import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/api_response.dart';
import '../config/api_config.dart';

class AuthService {
  Future<ApiResponse<LoginResponse>> login(
    String username,
    String password,
  ) async {
    try {
      final response = await http.post(
        Uri.parse('${ApiConfig.baseUrl}${ApiConfig.loginEndpoint}'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'username': username, 'password': password}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final loginResponse = LoginResponse.fromJson(data);
        return ApiResponse.success(loginResponse);
      } else {
        final errorData = jsonDecode(response.body);
        return ApiResponse.failure(errorData['message'] ?? 'Login failed');
      }
    } catch (e) {
      return ApiResponse.failure('Network error: ${e.toString()}');
    }
  }
}

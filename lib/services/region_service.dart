import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/api_response.dart';
import '../models/region.dart';
import '../config/api_config.dart';

class RegionService {
  Future<ApiResponse<Region>> searchRegion(String query) async {
    try {
      final response = await http.get(
        Uri.parse('${ApiConfig.baseUrl}${ApiConfig.regionEndpoint}/$query'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final region = Region.fromJson(data);
        return ApiResponse.success(region);
      } else {
        final errorData = jsonDecode(response.body);
        return ApiResponse.failure(errorData['message'] ?? 'Region not found');
      }
    } catch (e) {
      return ApiResponse.failure('Network error: ${e.toString()}');
    }
  }
}

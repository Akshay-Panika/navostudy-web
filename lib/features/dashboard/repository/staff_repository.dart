import 'package:dio/dio.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_urls.dart';
import '../model/staff_model.dart';

class StaffRepository {
  final Dio _dio = ApiClient.dio;

  Future<List<StaffProfile>> getStaffList() async {
    try {
      final response = await _dio.get(ApiUrls.staffProfileList);

      final dynamic data = response.data;

      // Supports both: [ {...}, {...} ] AND { "results": [...] }
      List<dynamic> rawList;
      if (data is List) {
        rawList = data;
      } else if (data is Map && data['results'] is List) {
        rawList = data['results'];
      } else {
        rawList = const [];
      }

      return rawList
          .whereType<Map<String, dynamic>>()
          .map(StaffProfile.fromJson)
          .toList();
    } on DioException catch (e) {
      final msg = e.response?.data is Map
          ? (e.response?.data['detail'] ?? e.response?.data['message'])
          : null;
      throw Exception(msg ?? e.message ?? 'Failed to load staff list');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }
}
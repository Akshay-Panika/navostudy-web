import 'package:dio/dio.dart';
import '../../../core/network/api_urls.dart';
import '../model/staff_profile_model.dart';

class StaffProfileRepository {
  final Dio _dio;

  StaffProfileRepository(this._dio);

  // GET STAFF LIST
  Future<List<StaffProfileModel>> getStaffList() async {
    final response = await _dio.get(ApiUrls.staffProfileList);

    if (response.statusCode == 200) {
      final List data = response.data;

      return data
          .map((e) => StaffProfileModel.fromJson(e))
          .toList();
    }

    throw Exception("Failed to load staff list");
  }

  // GET STAFF DETAIL
  Future<StaffProfileModel> getStaffDetail(int id) async {
    final response = await _dio.get(
      ApiUrls.staffProfileDetail(id),
    );

    if (response.statusCode == 200) {
      return StaffProfileModel.fromJson(response.data);
    }

    throw Exception("Failed to load staff detail");
  }
}
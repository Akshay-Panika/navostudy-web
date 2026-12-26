import 'package:dio/dio.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_urls.dart';
import '../model/wcn_model.dart';

class WcnRepository {
  final Dio _dio = ApiClient.dio;

  Future<WcnModel?> getWcn() async {
    final response = await _dio.get(ApiUrls.wcnList);
    final data = response.data;

    if (data is List && data.isNotEmpty) {
      return WcnModel.fromJson(data.first as Map<String, dynamic>);
    }
    if (data is Map<String, dynamic>) {
      return WcnModel.fromJson(data);
    }
    return null;
  }
}
import 'package:dio/dio.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/api_urls.dart';
import '../model/testimonial_model.dart';

class TestimonialsRepository {
  final Dio _dio = ApiClient.dio;

  Future<TestimonialsResponse> getTestimonials() async {
    final response = await _dio.get(ApiUrls.reviewList);

    if (response.data is! Map) {
      throw Exception('Invalid review list response');
    }

    return TestimonialsResponse.fromJson(
      Map<String, dynamic>.from(response.data),
    );
  }
}
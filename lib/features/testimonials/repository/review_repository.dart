import 'package:dio/dio.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_urls.dart';
import '../model/review_model.dart';

class ReviewRepository {
  final Dio _dio = ApiClient.dio;

  // GET PUBLIC REVIEW LIST (Only Active)
  Future<List<ReviewModel>> getReviewList() async {
    final response = await _dio.get(ApiUrls.reviewList);

    final List data = response.data is List
        ? response.data
        : response.data['results'] ?? [];

    return data.map((e) => ReviewModel.fromJson(e)).toList();
  }
}
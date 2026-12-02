import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../../../core/widget/flutter_toast.dart';
import '../model/review_model.dart';
import '../repository/review_repository.dart';

class ReviewController extends GetxController {
  late final ReviewRepository _repository;

  final isLoading = false.obs;
  final reviewList = <ReviewModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _repository = ReviewRepository();
    fetchReviewList();
  }

  Future<void> fetchReviewList() async {
    try {
      isLoading.value = true;
      final data = await _repository.getReviewList();
      reviewList.assignAll(data); // Sirf active reviews aayenge
    } catch (e) {
      FlutterToast.error('Failed to load reviews: ${_errorMessage(e)}');
    } finally {
      isLoading.value = false;
    }
  }

  String _errorMessage(dynamic error) {
    if (error is DioException) {
      final data = error.response?.data;
      if (data is Map) {
        return data.entries.map((e) => '${e.key}: ${e.value}').join(', ');
      }
      return error.message ?? 'Network error';
    }
    return error.toString();
  }
}
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../model/testimonial_model.dart';
import '../repository/testimonials_repository.dart';

class TestimonialsController extends GetxController {
  final _repository = TestimonialsRepository();

  final isLoading = false.obs;
  final errorMessage = ''.obs;
  final headline = ''.obs;
  final description = ''.obs;
  final media = <SelectionMediaModel>[].obs;
  final testimonials = <TestimonialModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchTestimonials();
  }

  Future<void> fetchTestimonials() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final data = await _repository.getTestimonials();
      headline.value = data.headline;
      description.value = data.description;
      media.assignAll(data.media);
      testimonials.assignAll(data.testimonials);
    } catch (e) {
      errorMessage.value = e is DioException
          ? '${e.response?.statusCode ?? ''} ${e.message ?? 'Network error'}'
          : e.toString();
      debugPrint('Testimonials fetch error: ${errorMessage.value}');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshTestimonials() => fetchTestimonials();
}
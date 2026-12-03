import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../core/widget/flutter_toast.dart';
import '../model/about_model.dart';
import '../repository/about_repository.dart';

class AboutController extends GetxController {
  final AboutRepository _repository = AboutRepository();

  final aboutPages = <AboutPageModel>[].obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;

  AboutPageModel? get aboutData =>
      aboutPages.isEmpty ? null : aboutPages.first;

  @override
  void onInit() {
    super.onInit();
    fetchAboutPages();
  }

  Future<void> fetchAboutPages() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await _repository.fetchAboutPages();

      // Only display active About pages.
      final activePages = result
          .where((page) => page.isActive)
          .toList();

      aboutPages.assignAll(activePages);
    } catch (e, stackTrace) {
      debugPrint('ABOUT API ERROR: $e');
      debugPrintStack(stackTrace: stackTrace);

      errorMessage.value = _getErrorMessage(e);
      FlutterToast.error(errorMessage.value);
    } finally {
      isLoading.value = false;
    }
  }

  String _getErrorMessage(dynamic error) {
    if (error is DioException) {
      final data = error.response?.data;

      if (data is Map) {
        return data['message']?.toString() ??
            data.toString();
      }

      return error.message ?? 'Network error';
    }

    return error.toString();
  }
}
import 'package:get/get.dart';
import '../../../core/widget/flutter_toast.dart';
import '../model/landing_hero_model.dart';
import '../repository/landing_repository.dart';

class LandingController extends GetxController {

  final LandingRepository _repository = LandingRepository();

  final landingPages = <LandingHeroModel>[].obs;
  final isLoading = false.obs;
  final isSaving = false.obs;
  final errorMessage = "".obs;

  @override
  void onInit() {
    super.onInit();
    fetchLandingPages();
  }

  Future<void> fetchLandingPages() async {
    try {
      isLoading.value = true;
      errorMessage.value = "";

      final data = await _repository.fetchLandingPages();
      landingPages.assignAll(data);
    } catch (e) {
      errorMessage.value = e.toString();
      FlutterToast.error("Failed to load landing pages");
    } finally {
      isLoading.value = false;
    }
  }

}
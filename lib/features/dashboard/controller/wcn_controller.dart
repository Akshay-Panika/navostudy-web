import 'package:get/get.dart';
import '../model/wcn_model.dart';
import '../repository/wcn_repository.dart';

class WcnController extends GetxController {
  final WcnRepository _repository = WcnRepository();

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  final RxString headline = 'Why Choose Navostudy'.obs;
  final RxString description =
      'Trusted learning outcomes, experienced mentors, and structured preparation built for student success.'
          .obs;
  final RxList<WcnItemModel> items = <WcnItemModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchWcn();
  }

  Future<void> fetchWcn() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await _repository.getWcn();

      if (result != null) {
        headline.value = result.headline.isNotEmpty
            ? result.headline
            : 'Why Choose Navostudy';
        description.value = result.description.isNotEmpty
            ? result.description
            : description.value;
        items.assignAll(result.list);
      }
    } catch (e) {
      errorMessage.value = 'Failed to load WCN data: $e';
    } finally {
      isLoading.value = false;
    }
  }
}
import 'package:get/get.dart';
import '../model/staff_model.dart';
import '../repository/staff_repository.dart';

class StaffController extends GetxController {
  final StaffRepository _repository = StaffRepository();

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxList<StaffProfile> staffList = <StaffProfile>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchStaffList();
  }

  Future<void> fetchStaffList() async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await _repository.getStaffList();
      staffList.assignAll(result);
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshStaff() => fetchStaffList();
}
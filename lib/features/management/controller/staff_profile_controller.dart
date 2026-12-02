import 'package:get/get.dart';

import '../../../core/network/api_client.dart';
import '../../../core/widget/flutter_toast.dart';
import '../model/staff_profile_model.dart';
import '../repository/staff_profile_repository.dart';

class StaffProfileController extends GetxController {
  late final StaffProfileRepository _repository;

  final isLoading = false.obs;
  final staffList = <StaffProfileModel>[].obs;

  final selectedStaff = Rxn<StaffProfileModel>();

  @override
  void onInit() {
    super.onInit();

    _repository = StaffProfileRepository(ApiClient.dio);

    fetchStaffList();
  }

  // GET STAFF LIST
  Future<void> fetchStaffList() async {
    try {
      isLoading.value = true;

      final data = await _repository.getStaffList();

      staffList.assignAll(
        data.where((staff) => staff.isActive).toList(),
      );
    } catch (e) {
      FlutterToast.error("Failed to load staff: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // GET STAFF DETAIL
  Future<void> fetchStaffDetail(int id) async {
    try {
      isLoading.value = true;

      selectedStaff.value =
      await _repository.getStaffDetail(id);
    } catch (e) {
      FlutterToast.error("Failed to load staff detail: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
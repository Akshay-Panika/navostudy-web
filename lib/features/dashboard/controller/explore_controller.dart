import 'package:get/get.dart';

import '../model/explore_model.dart';
import '../repository/explore_repository.dart';


class ExploreController extends GetxController {

  final ExploreRepository repository;

  ExploreController({
    required this.repository,
  });

  final RxList<ExploreModel> exploreList =
      <ExploreModel>[].obs;

  final RxBool isLoading = false.obs;

  final RxString errorMessage = ''.obs;

  final RxInt selectedIndex = (-1).obs;


  ExploreModel? get section {

    if (exploreList.isEmpty) {
      return null;
    }

    return exploreList.first;
  }


  List<ExploreTabModel> get courses {

    return section?.list ?? [];
  }


  ExploreTabModel? get selectedCourse {

    final index = selectedIndex.value;

    if (index < 0 || index >= courses.length) {
      return null;
    }

    return courses[index];
  }


  @override
  void onInit() {

    super.onInit();

    fetchExploreList();
  }


  Future<void> fetchExploreList() async {

    try {

      isLoading.value = true;

      errorMessage.value = '';

      final result = await repository.getExploreList();

      exploreList.assignAll(result);

      selectedIndex.value = -1;

    } catch (e) {

      errorMessage.value = e
          .toString()
          .replaceFirst('Exception: ', '');

    } finally {

      isLoading.value = false;

    }
  }


  void selectCourse(int index) {

    if (index < 0 || index >= courses.length) {
      return;
    }

    selectedIndex.value =
    selectedIndex.value == index ? -1 : index;
  }


  void closeDetails() {

    selectedIndex.value = -1;
  }


  Future<void> refreshExploreList() async {

    await fetchExploreList();
  }
}
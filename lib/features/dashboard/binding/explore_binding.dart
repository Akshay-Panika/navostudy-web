
import 'package:get/get.dart';

import '../controller/explore_controller.dart';
import '../repository/explore_repository.dart';

class ExploreBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ExploreRepository>(
          () => ExploreRepository(),
    );

    Get.lazyPut<ExploreController>(
          () => ExploreController(
        repository: Get.find<ExploreRepository>(),
      ),
    );
  }
}

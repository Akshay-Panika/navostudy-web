
import 'package:get/get.dart';

import '../controller/auth_controller.dart';
import '../service/auth_service.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthService>(
          () => AuthService(),
      fenix: true,
    );

    Get.lazyPut<AuthController>(
          () => AuthController(),
      fenix: true,
    );
  }
}

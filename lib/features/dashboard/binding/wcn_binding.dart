import 'package:get/get.dart';
import '../controller/wcn_controller.dart';
import '../repository/wcn_repository.dart';

class WcnBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<WcnRepository>(() => WcnRepository(), fenix: true);
    Get.lazyPut<WcnController>(() => WcnController(), fenix: true);
  }
}
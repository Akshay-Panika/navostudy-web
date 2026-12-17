import 'package:get/get.dart';
import '../../features/courses/binding/course_binding.dart';
import '../../features/dashboard/binding/banner_binding.dart';
import '../../features/dashboard/binding/benefit_binding.dart';
import '../../features/dashboard/binding/category_binding.dart';
import '../../features/footer/controller/student_enquiry_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    BannerBinding().dependencies();
    BenefitBinding().dependencies();
    CategoryBinding().dependencies();
    CourseBinding().dependencies();
    Get.put<StudentEnquiryController>(
      StudentEnquiryController(),
      permanent: true,
    );
  }
}
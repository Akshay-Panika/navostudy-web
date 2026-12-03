import 'package:get/get.dart';
import '../../features/abouts/controller/about_controller.dart';
import '../../features/enquiry/controller/student_enquiry_controller.dart';
import '../../features/landing/controller/landing_controller.dart';
import '../../features/management/controller/staff_profile_controller.dart';
import '../../features/testimonials/controller/review_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
   Get.put<StudentEnquiryController>(StudentEnquiryController(), permanent: true);
   Get.put<StaffProfileController>(StaffProfileController(), permanent: true);
   Get.put<ReviewController>(ReviewController(), permanent: true);
   Get.put<LandingController>(LandingController(), permanent: true);
   Get.put<AboutController>(AboutController(), permanent: true);
  }
}
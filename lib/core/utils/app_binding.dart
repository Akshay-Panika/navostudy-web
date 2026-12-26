
import 'package:get/get.dart';

import '../../features/auth/binding/auth_binding.dart';

import '../../features/courses/binding/course_binding.dart';
import '../../features/dashboard/binding/banner_binding.dart';
import '../../features/dashboard/binding/benefit_binding.dart';
import '../../features/dashboard/binding/category_binding.dart';
import '../../features/dashboard/binding/explore_binding.dart';
import '../../features/dashboard/binding/testimonials_binding.dart';
import '../../features/dashboard/binding/wcn_binding.dart';
import '../../features/footer/controller/student_enquiry_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    // Authentication
    AuthBinding().dependencies();

    // Dashboard
    BannerBinding().dependencies();
    BenefitBinding().dependencies();
    CategoryBinding().dependencies();
    CourseBinding().dependencies();
    ExploreBinding().dependencies();
    WcnBinding().dependencies();

    // Testimonials
    TestimonialsBinding().dependencies();

    // Student Enquiry
    Get.put<StudentEnquiryController>(
      StudentEnquiryController(),
      permanent: true,
    );
  }
}

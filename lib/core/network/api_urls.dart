class ApiUrls {
  static const String baseUrl = "https://navostudy-backend.onrender.com/api/";
  static const String createStudentEnquiry = "enquiries/students/create/";

  // Staff Profile
  static const String staffProfileList = "staff/profile/list/";
  static String staffProfileDetail(int id) => "staff/profile/$id/";
  static const String reviewList = "ratting/reviews/list/";

  static const String landingList = "pages/landing/list/";
  static const String aboutList = "pages/abouts/list/";

  static const String bannerList = "pages/banner/";
  static const String beneftsList = "pages/benefts/";
  static const String categoryList = "pages/category/";
  static const String courseList = "pages/course/";
  static const String wcnList = "pages/wcn/";

  // Explore Our Courses
  static const String exploreList = "pages/explore/";



}

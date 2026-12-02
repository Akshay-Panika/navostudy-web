class ApiUrls {
  static const String baseUrl = "https://navostudy-backend.onrender.com/api/";
  static const String createStudentEnquiry = "enquiries/students/create/";

  // Staff Profile
  static const String staffProfileList = "staff/profile/list/";
  static String staffProfileDetail(int id) => "staff/profile/$id/";
  static const String reviewList = "ratting/reviews/list/";

}
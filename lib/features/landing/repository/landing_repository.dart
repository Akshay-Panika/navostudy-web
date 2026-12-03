
import '../../../core/network/api_client.dart';
import '../../../core/network/api_urls.dart';
import '../model/landing_hero_model.dart';

class LandingRepository {
  Future<List<LandingHeroModel>> fetchLandingPages() async {
    final response = await ApiClient.dio.get(ApiUrls.landingList);

    final data = response.data["data"];

    if (data is List) {
      return data
          .map((e) => LandingHeroModel.fromJson(
        Map<String, dynamic>.from(e),
      ))
          .toList();
    }

    return [];
  }
}
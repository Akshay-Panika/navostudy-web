import '../../../core/network/api_client.dart';
import '../../../core/network/api_urls.dart';
import '../model/about_model.dart';

class AboutRepository {
  Future<List<AboutPageModel>> fetchAboutPages() async {
    final response = await ApiClient.dio.get(
      ApiUrls.aboutList,
    );

    final responseData = response.data;

    dynamic data;

    if (responseData is Map && responseData.containsKey('data')) {
      data = responseData['data'];
    } else {
      data = responseData;
    }

    if (data is! List) {
      throw Exception('Invalid About API response.');
    }

    return data
        .whereType<Map>()
        .map(
          (item) => AboutPageModel.fromJson(
        Map<String, dynamic>.from(item),
      ),
    )
        .toList();
  }
}
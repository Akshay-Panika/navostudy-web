import '../../../core/network/api_client.dart';
import '../../../core/network/api_urls.dart';

import '../model/explore_model.dart';


class ExploreRepository {

  Future<List<ExploreModel>> getExploreList() async {

    try {

      final response = await ApiClient.dio.get(
        ApiUrls.exploreList,
      );

      final dynamic responseData = response.data;

      if (responseData is! List) {
        throw Exception(
          'Invalid explore API response',
        );
      }

      final result = responseData
          .whereType<Map>()
          .map(
            (item) => ExploreModel.fromJson(
          Map<String, dynamic>.from(item),
        ),
      )
          .toList();

      return result;

    } catch (e) {

      rethrow;

    }
  }
}
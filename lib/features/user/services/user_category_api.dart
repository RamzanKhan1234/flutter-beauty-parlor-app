import '../../../core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';

class UserCategoryApi {
  static Future<List<dynamic>> getCategories() async {
    final res = await ApiClient.get(ApiEndpoints.categories);
    return res;
  }
}

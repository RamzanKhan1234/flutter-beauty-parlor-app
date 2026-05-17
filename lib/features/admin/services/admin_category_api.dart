import '../../../core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';

class AdminCategoryApi {
  static Future<List<dynamic>> all() async {
    final res = await ApiClient.get(ApiEndpoints.adminCategories);
    if (res is List) return res;
    return res['data'] ?? [];
  }

  static Future<void> create(String name) async {
    await ApiClient.post(ApiEndpoints.adminCategories, {"name": name});
  }

  static Future<void> update(int id, String name) async {
    await ApiClient.post("${ApiEndpoints.adminCategories}/$id", {
      "_method": "PUT",
      "name": name,
    });
  }

  static Future<void> delete(int id) async {
    await ApiClient.post("${ApiEndpoints.adminCategories}/$id", {
      "_method": "DELETE",
    });
  }
}

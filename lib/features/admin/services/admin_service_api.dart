import '../../../core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';

class AdminServiceApi {
  static Future<List<dynamic>> all() async {
    final res = await ApiClient.get(ApiEndpoints.adminServices);
    if (res is List) return res;
    return res['data'] ?? [];
  }

  static Future<void> create(Map<String, dynamic> data) async {
    await ApiClient.post(ApiEndpoints.adminServices, data);
  }

  static Future<void> update(int id, Map<String, dynamic> data) async {
    await ApiClient.post("${ApiEndpoints.adminServices}/$id", {
      "_method": "PUT",
      ...data,
    });
  }

  static Future<void> delete(int id) async {
    await ApiClient.post("${ApiEndpoints.adminServices}/$id", {
      "_method": "DELETE",
    });
  }
}

import '../../../core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';

class UserServiceApi {
  static Future<List<dynamic>> servicesByCategory(int categoryId) async {
    final res = await ApiClient.get(
      "${ApiEndpoints.categories}/$categoryId/services",
      withAuth: false, // 🔥 PUBLIC API
    );

    print("SERVICES RESPONSE => $res"); // 🧪 DEBUG

    if (res is List) return res;
    return res['data'] ?? [];
  }
}

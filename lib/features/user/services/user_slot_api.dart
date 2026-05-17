import '../../../core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';

class UserSlotApi {
  static Future<List<dynamic>> getSlots() async {
    final res = await ApiClient.get(ApiEndpoints.slots);
    return res;
  }
}

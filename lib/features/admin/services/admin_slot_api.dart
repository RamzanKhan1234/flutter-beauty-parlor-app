import '../../../core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';

class AdminSlotApi {
  static Future<List<dynamic>> all() async {
    final res = await ApiClient.get(ApiEndpoints.adminSlots);
    if (res is List) return res;
    return res['data'] ?? [];
  }

  static Future<void> create({
    required String startTime,
    required String endTime,
  }) async {
    await ApiClient.post(ApiEndpoints.adminSlots, {
      "start_time": startTime,
      "end_time": endTime,
    });
  }

  static Future<void> update({
    required int id,
    required String startTime,
    required String endTime,
  }) async {
    await ApiClient.post("${ApiEndpoints.adminSlots}/$id", {
      "_method": "PUT",
      "start_time": startTime,
      "end_time": endTime,
    });
  }

  static Future<void> delete(int id) async {
    await ApiClient.post("${ApiEndpoints.adminSlots}/$id", {
      "_method": "DELETE",
    });
  }
}

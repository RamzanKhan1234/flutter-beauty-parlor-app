import '../../../core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';

class AdminAppointmentApi {
  static Future<List<dynamic>> allAppointments() async {
    final res = await ApiClient.get(ApiEndpoints.adminAppointments);

    if (res is List) return res;
    return res['data'] ?? [];
  }

  static Future<void> approve(int id) async {
    await ApiClient.post("${ApiEndpoints.adminAppointments}/$id/approve", {});
  }

  static Future<void> cancel(int id) async {
    await ApiClient.post("${ApiEndpoints.adminAppointments}/$id/cancel", {});
  }

  static Future<void> complete(int id) async {
    await ApiClient.post("${ApiEndpoints.adminAppointments}/$id/complete", {});
  }
}

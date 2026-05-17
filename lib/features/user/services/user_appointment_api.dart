import '../../../core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';

class UserAppointmentApi {
  // 🔹 BOOK APPOINTMENT (FIX)
  static Future<void> bookAppointment({
    required String date,
    required String slot,
    int? serviceId,
  }) async {
    await ApiClient.post(ApiEndpoints.bookAppointment, {
      "appointment_date": date,
      "slot_time": slot,
      "service_id": serviceId,
    });
  }

  // 🔹 GET MY APPOINTMENTS
  static Future<List<dynamic>> myAppointments() async {
    final res = await ApiClient.get(ApiEndpoints.myAppointments);

    if (res is List) return res;
    return res['data'] ?? [];
  }

  // 🔹 CANCEL APPOINTMENT
  static Future<void> cancelAppointment(int id) async {
    await ApiClient.post("${ApiEndpoints.baseUrl}/cancel-appointment/$id", {});
  }
}

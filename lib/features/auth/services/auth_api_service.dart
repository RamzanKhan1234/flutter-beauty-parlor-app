import '../../../core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';

class AuthApiService {
  static Future<void> register({
    required String name,
    required String email,
    String? phone,
    required String password,
  }) async {
    await ApiClient.post(ApiEndpoints.register, {
      "name": name,
      "email": email,
      "phone": phone,
      "password": password,
    });
  }

  static Future<Map<String, dynamic>> login(
    String email,
    String password,
  ) async {
    return await ApiClient.post(ApiEndpoints.login, {
      "email": email,
      "password": password,
    });
  }

  static Future<Map<String, dynamic>> profile() async {
    return await ApiClient.get(ApiEndpoints.profile);
  }

  static Future<void> logout() async {
    await ApiClient.post(ApiEndpoints.logout, {});
  }

  // FORGOT PASSWORD
  static Future<void> forgotPassword(String email) async {
    await ApiClient.post(ApiEndpoints.forgotPassword, {"email": email});
  }

  // RESET PASSWORD
  // static Future<void> resetPassword({
  //   required String email,
  //   required String token,
  //   required String password,
  // }) async {
  //   await ApiClient.post(ApiEndpoints.resetPassword, {
  //     "email": email,
  //     "token": token,
  //     "password": password,
  //     "password_confirmation": password,
  //   });
  // }

  // CHANGE PASSWORD (User + Admin)
  static Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    await ApiClient.post(ApiEndpoints.changePassword, {
      "current_password": currentPassword,
      "new_password": newPassword,
      "new_password_confirmation": newPassword,
    });
  }
}

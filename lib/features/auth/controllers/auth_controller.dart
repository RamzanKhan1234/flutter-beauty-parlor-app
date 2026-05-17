import '../../../core/storage/local_storage.dart';
import '../services/auth_api_service.dart';

class AuthController {
  // 🔐 LOGIN
  static Future<String> login(String email, String password) async {
    final res = await AuthApiService.login(email, password);

    // SAVE TOKEN & ROLE
    await LocalStorage.saveToken(res['token']);
    await LocalStorage.saveRole(res['role']);

    return res['role']; // admin OR user
  }

  // 📝 REGISTER (USER)
  static Future<void> register({
    required String name,
    required String email,
    String? phone,
    required String password,
  }) async {
    await AuthApiService.register(
      name: name,
      email: email,
      phone: phone,
      password: password,
    );
  }

  // 🚪 LOGOUT
  static Future<void> logout() async {
    try {
      await AuthApiService.logout();
    } catch (_) {
      // ignore API error (token may already be invalid)
    }

    await LocalStorage.clearAuth(); // ✅ FIXED
  }
}

import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  LocalStorage._(); // no instance

  static SharedPreferences? _prefs;

  // ==========================
  // KEYS
  // ==========================
  static const String _tokenKey = 'token';
  static const String _roleKey = 'role';

  // ==========================
  // INIT (OPTIONAL BUT GOOD)
  // ==========================
  static Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  static Future<SharedPreferences> _instance() async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  // ==========================
  // TOKEN
  // ==========================
  static Future<void> saveToken(String token) async {
    final prefs = await _instance();
    await prefs.setString(_tokenKey, token);
  }

  static Future<String?> getToken() async {
    final prefs = await _instance();
    return prefs.getString(_tokenKey);
  }

  static Future<bool> hasToken() async {
    final prefs = await _instance();
    return prefs.containsKey(_tokenKey);
  }

  // ==========================
  // ROLE
  // ==========================
  static Future<void> saveRole(String role) async {
    final prefs = await _instance();
    await prefs.setString(_roleKey, role);
  }

  static Future<String?> getRole() async {
    final prefs = await _instance();
    return prefs.getString(_roleKey);
  }

  // ==========================
  // AUTH HELPERS
  // ==========================
  static Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  // ==========================
  // CLEAR
  // ==========================
  static Future<void> clearAuth() async {
    final prefs = await _instance();
    await prefs.remove(_tokenKey);
    await prefs.remove(_roleKey);
  }

  static Future<void> clearAll() async {
    final prefs = await _instance();
    await prefs.clear();
  }
}

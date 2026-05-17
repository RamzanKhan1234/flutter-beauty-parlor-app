class ApiEndpoints {
  /// ==========================
  /// BASE CONFIG
  /// ==========================

  // ⚠️ CHANGE ONLY THIS FOR NEW SERVER
  static const String _host = "http://192.168.100.61:8000";

  // API VERSION (future proof)
  static const String _api = "/api";

  static String get baseUrl => _host + _api;

  /// ==========================
  /// AUTH
  /// ==========================
  static String get login => "$baseUrl/login";
  static String get register => "$baseUrl/register";
  static String get profile => "$baseUrl/profile";
  static String get logout => "$baseUrl/logout";

  static String get forgotPassword => "$baseUrl/forgot-password";
  static String get resetPassword => "$baseUrl/reset-password";
  static String get changePassword => "$baseUrl/change-password";

  /// ==========================
  /// USER
  /// ==========================
  static String get categories => "$baseUrl/categories";
  static String get services => "$baseUrl/services";
  static String get slots => "$baseUrl/available-slots";
  static String get bookAppointment => "$baseUrl/book-appointment";
  static String get myAppointments => "$baseUrl/my-appointments";

  /// ==========================
  /// ADMIN
  /// ==========================
  static String get adminCategories => "$baseUrl/admin/categories";
  static String get adminServices => "$baseUrl/admin/services";
  static String get adminSlots => "$baseUrl/admin/slots";
  static String get adminAppointments => "$baseUrl/admin/appointments";
}

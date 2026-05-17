import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../storage/local_storage.dart';
import 'api_exception.dart';

class ApiClient {
  static const Duration _timeout = Duration(seconds: 15);

  // ==========================
  // GET
  // ==========================
  static Future<dynamic> get(String url, {bool withAuth = true}) async {
    final headers = await _buildHeaders(withAuth);

    return _request(() => http.get(Uri.parse(url), headers: headers));
  }

  // ==========================
  // POST
  // ==========================
  static Future<dynamic> post(
    String url,
    Map<String, dynamic> body, {
    bool withAuth = true,
  }) async {
    final headers = await _buildHeaders(withAuth);

    return _request(
      () => http.post(Uri.parse(url), headers: headers, body: jsonEncode(body)),
    );
  }

  // ==========================
  // CORE REQUEST HANDLER
  // ==========================
  static Future<dynamic> _request(
    Future<http.Response> Function() request,
  ) async {
    try {
      final response = await request().timeout(_timeout);
      return _handleResponse(response);
    } on ApiException {
      rethrow; // ✅ VERY IMPORTANT
    } on SocketException {
      throw ApiException("No internet connection");
    } on TimeoutException {
      throw ApiException("Request timeout. Please try again");
    } on HttpException {
      throw ApiException("Server error occurred");
    } on FormatException {
      throw ApiException("Invalid server response");
    } catch (e) {
      throw ApiException(_safeMessage(e));
    }
  }

  // ==========================
  // HEADERS
  // ==========================
  static Future<Map<String, String>> _buildHeaders(bool withAuth) async {
    final headers = <String, String>{
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    };

    if (withAuth) {
      final token = await LocalStorage.getToken();
      if (token != null && token.isNotEmpty) {
        headers['Authorization'] = 'Bearer $token';
      }
    }

    return headers;
  }

  // ==========================
  // RESPONSE HANDLER
  // ==========================
  static dynamic _handleResponse(http.Response res) {
    dynamic data;

    try {
      data = jsonDecode(res.body);
    } catch (_) {
      throw ApiException("Server returned invalid data");
    }

    print(res.body);

    if (res.statusCode >= 200 && res.statusCode < 300) {
      return data;
    }

    if (res.statusCode == 401 || res.statusCode == 403) {
      throw ApiException(
        "Session expired. Please login again.",
        statusCode: res.statusCode,
      );
    }

    if (data is Map && data.containsKey('message')) {
      throw ApiException(
        data['message'].toString(),
        statusCode: res.statusCode,
      );
    }

    throw ApiException("Something went wrong", statusCode: res.statusCode);
  }

  // ==========================
  // SAFE MESSAGE
  // ==========================
  static String _safeMessage(Object e) {
    final msg = e.toString();
    if (msg.contains('ApiException')) {
      return msg.replaceAll('ApiException:', '').trim();
    }
    return "Unexpected error occurred";
  }
}

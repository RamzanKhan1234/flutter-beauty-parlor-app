import 'dart:async';
import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';

class DeepLinkHandler {
  DeepLinkHandler._(); // prevent instance creation

  static final AppLinks _appLinks = AppLinks();
  static StreamSubscription<Uri>? _subscription;
  static bool _initialized = false;

  /// Call this once (usually in main.dart or splash screen)
  static Future<void> init(GlobalKey<NavigatorState> navigatorKey) async {
    if (_initialized) return;
    _initialized = true;

    // ---------------- COLD START ----------------
    try {
      final Uri? initialUri = await _appLinks.getInitialLink();
      if (initialUri != null) {
        _handleUri(initialUri, navigatorKey);
      }
    } catch (_) {
      // silently fail (no crash)
    }

    // ---------------- BACKGROUND / FOREGROUND ----------------
    _subscription = _appLinks.uriLinkStream.listen(
      (uri) {
        _handleUri(uri, navigatorKey);
      },
      onError: (_) {
        // no-op (safe for production)
      },
    );
  }

  /// Cleanly cancel stream
  static void dispose() {
    _subscription?.cancel();
    _subscription = null;
    _initialized = false;
  }

  // ==========================
  // URI HANDLER
  // ==========================
  static void _handleUri(Uri uri, GlobalKey<NavigatorState> navigatorKey) {
    // beautyparlor://reset-password?token=xxx&email=yyy
    if (uri.host == 'reset-password') {
      final token = uri.queryParameters['token'];
      final email = uri.queryParameters['email'];

      if (token == null || email == null) return;

      final context = navigatorKey.currentContext;
      if (context == null) return;

      Navigator.pushNamed(
        context,
        '/reset-password',
        arguments: {'token': token, 'email': email},
      );
    }
  }
}

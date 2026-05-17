import 'package:flutter/material.dart';

import 'features/splash/splash_screen.dart';
import 'core/deeplink/deep_link_handler.dart';
import 'navigator_key.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Beauty Parlor App',
      debugShowCheckedModeBanner: false,
      navigatorKey: navigatorKey,
      home: const AppRoot(),
    );
  }
}

class AppRoot extends StatefulWidget {
  const AppRoot({super.key});

  @override
  State<AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<AppRoot> {
  @override
  void initState() {
    super.initState();

    // ✅ Deep link sirf yahan init hoga
    WidgetsBinding.instance.addPostFrameCallback((_) {
      DeepLinkHandler.init(navigatorKey);
    });
  }

  @override
  void dispose() {
    DeepLinkHandler.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const SplashScreen();
  }
}

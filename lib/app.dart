import 'package:flutter/material.dart';

import 'routes/app_routes.dart';
import 'screens/about_page.dart';
import 'screens/contact_page.dart';
import 'screens/home_page.dart';
import 'theme/app_theme.dart';

/// Root widget of the application.
///
/// Keeps the app configuration (theme + routes) in one place so the
/// individual pages stay small and focused on their own content.
class NavigationDemoApp extends StatelessWidget {
  const NavigationDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Navigation Demo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: AppRoutes.home,
      routes: {
        AppRoutes.home: (_) => const HomePage(),
        AppRoutes.about: (_) => const AboutPage(),
        AppRoutes.contact: (_) => const ContactPage(),
      },
    );
  }
}

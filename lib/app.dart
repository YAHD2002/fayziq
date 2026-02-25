import 'package:flutter/material.dart';
import 'routes/routes.dart';
import 'routes/app_routes.dart';
import 'utils/theme/theme.dart';

class FayziqApp extends StatelessWidget {
  const FayziqApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fayziq',
      debugShowCheckedModeBanner: false,
      theme: FayziqTheme.lightTheme,

      // ✅ Start from Splash
      initialRoute: AppRoutes.splash,

      // ✅ Centralized routing
      onGenerateRoute: AppPages.generateRoute,
    );
  }
}
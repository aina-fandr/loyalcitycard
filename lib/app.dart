// lib/app.dart
import 'package:flutter/material.dart';
import 'theme.dart';
import 'routes.dart';

class LoyalcityCardApp extends StatelessWidget {
  const LoyalcityCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LoyalcityCard',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.login,
      onGenerateRoute: AppRoutes.generateRoute,
    );
  }
}
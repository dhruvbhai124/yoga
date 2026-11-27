import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const YogaAsanaApp());
}

/// Root widget for the PranaFlow Yoga Guide application.
class YogaAsanaApp extends StatelessWidget {
  const YogaAsanaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PranaFlow Yoga Guide',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'screens/main_nav_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(
    const ProviderScope(child: KBeautyApp()),
  );
}

class KBeautyApp extends StatelessWidget {
  const KBeautyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'K-Beauty Concierge',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        primaryColor: AppColors.primaryPinkStrong,
        useMaterial3: true,
      ),
      home: const MainNavScreen(),
    );
  }
}
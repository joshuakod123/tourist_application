import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'screens/home_screen.dart'; // 홈 화면 바로 연결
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
        primaryColor: AppColors.pinkDeep,
        useMaterial3: true,
        // 폰트 설정이 안 되어있다면 기본 폰트 사용
        fontFamily: 'NotoSans',
      ),
      // 복잡한 네비게이션 대신 홈 화면을 바로 띄웁니다.
      home: const HomeScreen(),
    );
  }
}
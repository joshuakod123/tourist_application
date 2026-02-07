import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // 메인 컬러: 부드러운 연핑크 (피부과 느낌)
  static const Color primaryPink = Color(0xFFFFE0E6);
  static const Color primaryPinkStrong = Color(0xFFFF8FA3);

  // 서브 컬러: 신뢰감을 주는 연초록 (회복, 안전)
  static const Color secondaryGreen = Color(0xFFE0F7FA);
  static const Color secondaryGreenStrong = Color(0xFF4DD0E1);

  // 텍스트 컬러 (토스처럼 완전 블랙보다는 진한 회색 사용)
  static const Color textDark = Color(0xFF191F28);
  static const Color textGray = Color(0xFF8B95A1);
  static const Color background = Color(0xFFF2F4F6); // 토스 배경색
  static const Color white = Colors.white;
}

// 텍스트 스타일 정의
TextStyle tossStyle({double size = 16, FontWeight weight = FontWeight.w400, Color color = AppColors.textDark}) {
  return GoogleFonts.notoSans(
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: 1.4,
  );
}
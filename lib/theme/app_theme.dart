import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // 배경: 눈이 편한 옅은 회색 (토스 스타일)
  static const Color background = Color(0xFFF2F4F6);
  static const Color white = Colors.white;

  // 메인 브랜드 컬러 (파스텔 톤)
  static const Color primaryPink = Color(0xFFFFEEF3); // 배경용 연핑크
  static const Color primaryPinkStrong = Color(0xFFFF5F85); // 버튼용 진한 핑크

  static const Color secondaryGreen = Color(0xFFE8F5E9); // 배경용 연초록
  static const Color secondaryGreenStrong = Color(0xFF00BFA5); // 강조용 민트

  // 텍스트 컬러 (완전 검정이 아닌 부드러운 차콜)
  static const Color textMain = Color(0xFF191F28);
  static const Color textSub = Color(0xFF8B95A1);
  static const Color textLight = Color(0xFFB0B8C1);
}

// 폰트 스타일: 가독성 높은 Noto Sans 적용
TextStyle appFont({
  double size = 16,
  FontWeight weight = FontWeight.w400,
  Color color = AppColors.textMain,
  double? height,
}) {
  return GoogleFonts.notoSans(
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: height ?? 1.4, // 시원한 줄간격
  );
}
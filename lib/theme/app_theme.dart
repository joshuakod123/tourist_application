import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Backgrounds: 눈이 편안한 파스텔 톤
  static const Color background = Color(0xFFF2F4F6); // 토스 배경색 (연한 회색)
  static const Color white = Colors.white;

  // Brand Colors
  static const Color pinkSoft = Color(0xFFFFF0F5); // 연핑크 (배경용)
  static const Color pinkDeep = Color(0xFFFF5F85); // 진한 핑크 (버튼/강조)

  static const Color greenSoft = Color(0xFFE0F2F1); // 연초록 (배경용)
  static const Color greenDeep = Color(0xFF00BFA5); // 진한 초록 (신뢰/성공)

  // Text Colors
  static const Color textBlack = Color(0xFF191F28); // 완전 검정보다 부드러운 차콜
  static const Color textGray = Color(0xFF8B95A1);  // 서브 텍스트
  static const Color textLight = Color(0xFFB0B8C1); // 더 연한 텍스트
}

// Typography: 가독성 높은 Noto Sans 적용
TextStyle appFont({
  double size = 16,
  FontWeight weight = FontWeight.w400,
  Color color = AppColors.textBlack,
  double? height,
}) {
  return GoogleFonts.notoSans(
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: height ?? 1.5, // 줄간격을 넉넉하게 주어 읽기 편하게 함
  );
}
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // 배경색: 완전 흰색보다는 눈이 편한 옅은 회색 (토스 스타일)
  static const Color background = Color(0xFFF2F4F6);
  static const Color white = Colors.white;

  // 메인 컬러: 연핑크 (브랜드 컬러)
  static const Color primaryPink = Color(0xFFFFEEF3); // 배경용 아주 연한 핑크
  static const Color primaryPinkStrong = Color(0xFFFF4B77); // 포인트용 진한 핑크

  // 서브 컬러: 연초록 (신뢰, 회복)
  static const Color secondaryGreen = Color(0xFFE8F5E9); // 배경용 아주 연한 초록
  static const Color secondaryGreenStrong = Color(0xFF00BFA5); // 포인트용 민트

  // 텍스트
  static const Color textMain = Color(0xFF191F28); // 검정보다 부드러운 차콜
  static const Color textSub = Color(0xFF8B95A1);  // 회색 텍스트
}

// 폰트 스타일 (토스처럼 굵고 시원하게)
TextStyle appFont({
  double size = 16,
  FontWeight weight = FontWeight.w400,
  Color color = AppColors.textMain
}) {
  return GoogleFonts.notoSans(
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: 1.5, // 줄간격 넉넉하게
  );
}
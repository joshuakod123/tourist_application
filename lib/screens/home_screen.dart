import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../theme/app_theme.dart';
import '../models/treatment.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(locale: 'ko_KR', symbol: '₩');

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        title: Text("K-Beauty Connector", style: tossStyle(size: 20, weight: FontWeight.w700)),
        centerTitle: false,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: dummyTreatments.length,
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final item = dummyTreatments[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => DetailScreen(treatment: item)),
              );
            },
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(24), // 둥근 모서리 (토스 스타일)
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: Row(
                children: [
                  // 텍스트 정보
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.title, style: tossStyle(size: 18, weight: FontWeight.w700)),
                        const SizedBox(height: 8),
                        Text(item.description, style: tossStyle(size: 14, color: AppColors.textGray)),
                        const SizedBox(height: 12),
                        Text(currencyFormat.format(item.price), style: tossStyle(size: 18, weight: FontWeight.w600, color: AppColors.primaryPinkStrong)),
                      ],
                    ),
                  ),
                  // 이미지 썸네일
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: AppColors.secondaryGreen,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(Icons.spa, color: AppColors.secondaryGreenStrong, size: 40),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
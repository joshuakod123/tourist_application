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
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // 1. 헤더 (토스처럼 큰 글씨)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 40, 24, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("안녕하세요,", style: appFont(size: 18, color: AppColors.textSub)),
                    const SizedBox(height: 8),
                    Text("오늘 어떤 시술을\n고민하고 계신가요?",
                        style: appFont(size: 26, weight: FontWeight.w800)),
                  ],
                ),
              ),
            ),

            // 2. 카테고리 (가로 스크롤 칩)
            SliverToBoxAdapter(
              child: SizedBox(
                height: 50,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  children: [
                    _buildCategoryChip("전체", isSelected: true),
                    _buildCategoryChip("리프팅"),
                    _buildCategoryChip("쁘띠시술"),
                    _buildCategoryChip("피부케어"),
                  ],
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 24)),

            // 3. 시술 리스트 (카드형)
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                      (context, index) {
                    final item = dummyTreatments[index];
                    return _buildTreatmentCard(context, item, currencyFormat);
                  },
                  childCount: dummyTreatments.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryChip(String label, {bool isSelected = false}) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.textMain : AppColors.white,
        borderRadius: BorderRadius.circular(30),
        border: isSelected ? null : Border.all(color: Colors.grey.shade200),
      ),
      child: Center(
        child: Text(label,
            style: appFont(
                size: 15,
                weight: FontWeight.w600,
                color: isSelected ? Colors.white : AppColors.textSub
            )
        ),
      ),
    );
  }

  Widget _buildTreatmentCard(BuildContext context, Treatment item, NumberFormat format) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(treatment: item))),
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(28), // 둥근 모서리 강조
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 16, offset: const Offset(0, 8)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 상단: 뱃지 및 아이콘
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.primaryPink,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text("인기 시술", style: appFont(size: 12, weight: FontWeight.w700, color: AppColors.primaryPinkStrong)),
                ),
                Icon(Icons.arrow_forward_ios_rounded, size: 16, color: AppColors.textSub),
              ],
            ),
            const SizedBox(height: 16),

            // 시술명 및 설명
            Text(item.title, style: appFont(size: 20, weight: FontWeight.w800)),
            const SizedBox(height: 6),
            Text(item.description, style: appFont(size: 15, color: AppColors.textSub)),

            const SizedBox(height: 20),
            Divider(color: AppColors.background, thickness: 1),
            const SizedBox(height: 16),

            // 가격 (우측 정렬, 강조)
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text("예상 비용", style: appFont(size: 14, color: AppColors.textSub)),
                const SizedBox(width: 8),
                Text(format.format(item.price), style: appFont(size: 20, weight: FontWeight.w800, color: AppColors.secondaryGreenStrong)),
              ],
            )
          ],
        ),
      ),
    );
  }
}
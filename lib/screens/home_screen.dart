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

    return CustomScrollView(
      slivers: [
        // 1. 헤더 (인사말)
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 60, 24, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("K-Beauty", style: appFont(size: 20, weight: FontWeight.w800, color: AppColors.primaryPinkStrong)),
                    const Icon(Icons.notifications_none_rounded, size: 28, color: AppColors.textMain),
                  ],
                ),
                const SizedBox(height: 24),
                Text("어떤 시술을\n찾고 계신가요?", style: appFont(size: 26, weight: FontWeight.w700, height: 1.3)),
              ],
            ),
          ),
        ),

        // 2. 카테고리 (칩)
        SliverToBoxAdapter(
          child: SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              children: [
                _buildChip("전체", true),
                _buildChip("리프팅", false),
                _buildChip("쁘띠시술", false),
                _buildChip("스킨케어", false),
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
                return _buildCard(context, item, currencyFormat);
              },
              childCount: dummyTreatments.length,
            ),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 100)), // 하단 여백
      ],
    );
  }

  Widget _buildChip(String label, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.textMain : AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: isSelected ? null : Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: Center(
        child: Text(label,
            style: appFont(
              size: 14, weight: FontWeight.w600,
              color: isSelected ? Colors.white : AppColors.textSub,
            )),
      ),
    );
  }

  Widget _buildCard(BuildContext context, Treatment item, NumberFormat format) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(treatment: item))),
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05), // Toss 스타일 연한 그림자
              blurRadius: 16, offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 이미지 영역
            Container(
              height: 160,
              decoration: BoxDecoration(
                  color: AppColors.primaryPink,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                  image: DecorationImage(
                    image: NetworkImage(item.imageUrl),
                    fit: BoxFit.cover,
                  )
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: 16, right: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(color: Colors.white.withOpacity(0.9), borderRadius: BorderRadius.circular(12)),
                      child: Row(
                        children: [
                          const Icon(Icons.star_rounded, size: 14, color: Colors.amber),
                          const SizedBox(width: 4),
                          Text("4.9", style: appFont(size: 12, weight: FontWeight.w700)),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
            // 텍스트 영역
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title, style: appFont(size: 18, weight: FontWeight.w700)),
                  const SizedBox(height: 6),
                  Text(item.description, style: appFont(size: 14, color: AppColors.textSub)),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("예상 금액", style: appFont(size: 13, color: AppColors.textLight)),
                      Text(format.format(item.price), style: appFont(size: 18, weight: FontWeight.w800, color: AppColors.textMain)),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
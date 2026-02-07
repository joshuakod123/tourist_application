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
        bottom: false,
        child: CustomScrollView(
          slivers: [
            // 1. 헤더 (인사말)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("K-Beauty", style: appFont(size: 20, weight: FontWeight.w800, color: AppColors.pinkDeep)),
                        const CircleAvatar(
                          backgroundColor: AppColors.white,
                          child: Icon(Icons.notifications_none, color: AppColors.textBlack),
                        )
                      ],
                    ),
                    const SizedBox(height: 24),
                    Text("어떤 시술을\n찾고 계신가요?", style: appFont(size: 28, weight: FontWeight.w700, height: 1.3)),
                  ],
                ),
              ),
            ),

            // 2. 카테고리 (가로 스크롤)
            SliverToBoxAdapter(
              child: SizedBox(
                height: 48,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  children: [
                    _buildCategoryChip("전체", isSelected: true),
                    _buildCategoryChip("리프팅"),
                    _buildCategoryChip("피부관리"),
                    _buildCategoryChip("쁘띠시술"),
                    _buildCategoryChip("다이어트"),
                  ],
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 24)),

            // 3. 시술 리스트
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
            const SliverToBoxAdapter(child: SizedBox(height: 40)), // 하단 여백
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryChip(String label, {bool isSelected = false}) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.textBlack : AppColors.white,
        borderRadius: BorderRadius.circular(24),
        border: isSelected ? null : Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      alignment: Alignment.center,
      child: Text(label,
          style: appFont(
              size: 15,
              weight: FontWeight.w600,
              color: isSelected ? Colors.white : AppColors.textGray
          )
      ),
    );
  }

  Widget _buildTreatmentCard(BuildContext context, Treatment item, NumberFormat format) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(treatment: item))),
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 16, offset: const Offset(0, 8)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 썸네일 영역 (플레이스홀더)
            Container(
              height: 180,
              decoration: BoxDecoration(
                  color: AppColors.pinkSoft,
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
                          const Icon(Icons.star_rounded, size: 16, color: Colors.amber),
                          const SizedBox(width: 4),
                          Text("4.9", style: appFont(size: 12, weight: FontWeight.w700)),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title, style: appFont(size: 20, weight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  Text(item.description, style: appFont(size: 15, color: AppColors.textGray), maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("예상 비용", style: appFont(size: 14, color: AppColors.textLight)),
                      Text(format.format(item.price), style: appFont(size: 18, weight: FontWeight.w800, color: AppColors.textBlack)),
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
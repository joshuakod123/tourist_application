import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import 'package:intl/intl.dart';
import '../models/treatment.dart';
import '../theme/app_theme.dart';
import '../providers/cart_provider.dart';
import 'quote_screen.dart';

class DetailScreen extends ConsumerWidget {
  final Treatment treatment;

  const DetailScreen({super.key, required this.treatment});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currencyFormat = NumberFormat.currency(locale: 'ko_KR', symbol: '₩');

    return Scaffold(
      backgroundColor: AppColors.white, // 전체 흰색 배경
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              // 1. 3D 뷰어 (상단 전체 차지)
              SliverAppBar(
                expandedHeight: 400,
                pinned: true,
                backgroundColor: AppColors.background,
                leading: Container(
                  margin: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.black),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                flexibleSpace: FlexibleSpaceBar(
                  background: treatment.model3dUrl != null
                      ? ModelViewer(
                    src: treatment.model3dUrl!,
                    alt: "3D Model",
                    autoRotate: true,
                    cameraControls: true,
                    backgroundColor: AppColors.background,
                  )
                      : const Center(child: Text("3D 모델 준비중")),
                ),
              ),

              // 2. 상세 설명 내용
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 30, 24, 120), // 하단 버튼 공간 확보
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppColors.secondaryGreen,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text("외국인 부가세 환급 가능", style: appFont(size: 13, color: AppColors.secondaryGreenStrong, weight: FontWeight.w700)),
                      ),
                      const SizedBox(height: 16),
                      Text(treatment.title, style: appFont(size: 26, weight: FontWeight.w800)),
                      const SizedBox(height: 10),
                      Text(treatment.description, style: appFont(size: 16, color: AppColors.textSub, weight: FontWeight.w500)),

                      const SizedBox(height: 40),
                      Text("시술 정보", style: appFont(size: 18, weight: FontWeight.w700)),
                      const SizedBox(height: 16),
                      _buildInfoRow("시술 시간", "30분 내외"),
                      _buildInfoRow("마취 방법", "연고 마취"),
                      _buildInfoRow("회복 기간", "즉시 일상생활 가능"),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // 3. 하단 고정 버튼 (Floating Bottom Bar)
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 40),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, -5))
                ],
                borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("예상 견적", style: appFont(size: 13, color: AppColors.textSub)),
                      Text(currencyFormat.format(treatment.price), style: appFont(size: 20, weight: FontWeight.w800)),
                    ],
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: () {
                      ref.read(cartProvider.notifier).addToCart(treatment);
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const QuoteScreen()));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryPinkStrong,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      elevation: 0,
                    ),
                    child: Text("견적서 담기", style: appFont(size: 16, weight: FontWeight.w700, color: Colors.white)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: appFont(color: AppColors.textSub)),
          Text(value, style: appFont(weight: FontWeight.w600)),
        ],
      ),
    );
  }
}
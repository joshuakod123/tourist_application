import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import 'package:intl/intl.dart';
import '../models/treatment.dart';
import '../theme/app_theme.dart';
import '../providers/cart_provider.dart';

class DetailScreen extends ConsumerWidget {
  final Treatment treatment;

  const DetailScreen({super.key, required this.treatment});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currencyFormat = NumberFormat.currency(locale: 'ko_KR', symbol: '₩');

    return Scaffold(
      backgroundColor: AppColors.white,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 400,
                pinned: true,
                backgroundColor: AppColors.background,
                leading: IconButton(
                  icon: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                      child: const Icon(Icons.arrow_back, color: Colors.black, size: 20)
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
                flexibleSpace: FlexibleSpaceBar(
                  background: treatment.model3dUrl != null
                      ? ModelViewer(
                    src: treatment.model3dUrl!,
                    alt: "3D Model",
                    autoRotate: true,
                    cameraControls: true,
                    backgroundColor: AppColors.primaryPink,
                  )
                      : Container(color: AppColors.primaryPink, child: const Center(child: Text("3D 모델 준비중"))),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 32, 24, 120),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(color: AppColors.secondaryGreen, borderRadius: BorderRadius.circular(8)),
                        child: Text("외국인 세금 환급 가능", style: appFont(size: 13, color: AppColors.secondaryGreenStrong, weight: FontWeight.w700)),
                      ),
                      const SizedBox(height: 16),
                      Text(treatment.title, style: appFont(size: 24, weight: FontWeight.w800)),
                      const SizedBox(height: 12),
                      Text(treatment.description, style: appFont(size: 16, color: AppColors.textSub, height: 1.6)),
                      const SizedBox(height: 40),
                      Text("시술 정보", style: appFont(size: 18, weight: FontWeight.w700)),
                      const SizedBox(height: 16),
                      // ... 아이콘 정보들 추가 가능
                    ],
                  ),
                ),
              ),
            ],
          ),

          // 하단 플로팅 버튼
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 40),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 20, offset: const Offset(0, -5))
                ],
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
                      ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("견적서에 담겼습니다.", style: appFont(color: Colors.white)),
                            backgroundColor: AppColors.textMain,
                            behavior: SnackBarBehavior.floating,
                          )
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryPinkStrong,
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      elevation: 0,
                    ),
                    child: Text("담기", style: appFont(size: 16, weight: FontWeight.w700, color: Colors.white)),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
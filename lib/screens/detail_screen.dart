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
                expandedHeight: 450,
                pinned: true,
                backgroundColor: AppColors.background,
                leading: IconButton(
                  icon: const Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                      child: Icon(Icons.arrow_back, color: Colors.black, size: 20)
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
                    backgroundColor: AppColors.pinkSoft, // 연핑크 배경 위에서 모델링 회전
                  )
                      : Container(color: AppColors.pinkSoft, child: const Center(child: Text("3D 모델 준비중"))),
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
                        decoration: BoxDecoration(color: AppColors.greenSoft, borderRadius: BorderRadius.circular(8)),
                        child: Text("외국인 세금 환급 가능", style: appFont(size: 13, color: AppColors.greenDeep, weight: FontWeight.w700)),
                      ),
                      const SizedBox(height: 16),
                      Text(treatment.title, style: appFont(size: 26, weight: FontWeight.w800)),
                      const SizedBox(height: 12),
                      Text(treatment.description, style: appFont(size: 16, color: AppColors.textGray, height: 1.6)),
                      const SizedBox(height: 40),

                      // 시술 정보 아이콘
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildIconInfo(Icons.timer_outlined, "30분"),
                          _buildIconInfo(Icons.healing_outlined, "즉시 회복"),
                          _buildIconInfo(Icons.local_hospital_outlined, "마취 없음"),
                        ],
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // 하단 고정 바 (Floating Bottom Bar)
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 40),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 20, offset: const Offset(0, -5))],
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("예상 견적", style: appFont(size: 13, color: AppColors.textGray)),
                      Text(currencyFormat.format(treatment.price), style: appFont(size: 20, weight: FontWeight.w800)),
                    ],
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: () {
                      ref.read(cartProvider.notifier).addToCart(treatment);
                      ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("견적서에 추가되었습니다.", style: appFont(color: Colors.white)),
                            backgroundColor: AppColors.textBlack,
                            behavior: SnackBarBehavior.floating,
                          )
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.pinkDeep,
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      elevation: 0,
                    ),
                    child: Text("견적서 담기", style: appFont(size: 16, weight: FontWeight.w700, color: Colors.white)),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildIconInfo(IconData icon, String text) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: AppColors.background, shape: BoxShape.circle),
          child: Icon(icon, color: AppColors.textBlack, size: 24),
        ),
        const SizedBox(height: 8),
        Text(text, style: appFont(size: 14, weight: FontWeight.w600, color: AppColors.textGray)),
      ],
    );
  }
}
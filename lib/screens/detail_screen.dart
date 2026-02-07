import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import '../models/treatment.dart';
import '../theme/app_theme.dart';
import '../providers/cart_provider.dart';
import 'quote_screen.dart';

class DetailScreen extends ConsumerWidget {
  final Treatment treatment;

  const DetailScreen({super.key, required this.treatment});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.textDark),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // 1. 3D 뷰어 영역 (핵심)
          Expanded(
            flex: 5,
            child: Container(
              color: AppColors.background,
              child: treatment.model3dUrl != null
                  ? ModelViewer(
                src: treatment.model3dUrl!, // .glb 파일 주소
                alt: "A 3D model of ${treatment.title}",
                autoRotate: true, // 자동 회전
                cameraControls: true, // 터치로 조작 가능
                backgroundColor: AppColors.background,
              )
                  : const Center(child: Text("No 3D Model Available")),
            ),
          ),

          // 2. 설명 및 버튼 영역
          Expanded(
            flex: 4,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("How it works", style: tossStyle(size: 14, color: AppColors.primaryPinkStrong, weight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  Text(treatment.title, style: tossStyle(size: 24, weight: FontWeight.w800)),
                  const SizedBox(height: 12),
                  Text(
                    "This 3D model shows the target area for the procedure. Rotate to see the muscle layers.",
                    style: tossStyle(size: 15, color: AppColors.textGray),
                  ),
                  const Spacer(),

                  // 장바구니 담기 버튼
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        ref.read(cartProvider.notifier).addToCart(treatment);
                        // 견적서 화면으로 바로 이동 (토스 스타일: 빠른 진행)
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const QuoteScreen()));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryPinkStrong,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        elevation: 0,
                      ),
                      child: Text("Add to Estimate", style: tossStyle(size: 18, color: AppColors.white, weight: FontWeight.w700)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
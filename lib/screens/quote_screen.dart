import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../theme/app_theme.dart';
import '../providers/cart_provider.dart';

class QuoteScreen extends ConsumerWidget {
  const QuoteScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartItems = ref.watch(cartProvider);
    final currencyFormat = NumberFormat.currency(locale: 'ko_KR', symbol: '₩');

    // 계산 로직
    int subtotal = ref.read(cartProvider.notifier).totalPrice;
    int taxRefundEstimate = (subtotal * 0.07).round(); // 약 7% 환급 가정
    int finalPrice = subtotal - taxRefundEstimate;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text("예상 견적서", style: appFont(size: 18, weight: FontWeight.w700)),
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.textMain,
        elevation: 0,
        actions: [
          // 장바구니 비우기 버튼
          IconButton(
            icon: const Icon(Icons.delete_outline, color: AppColors.textSub),
            onPressed: () {
              ref.read(cartProvider.notifier).clearCart();
              Navigator.pop(context);
            },
          )
        ],
      ),
      body: cartItems.isEmpty
          ? Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.shopping_cart_outlined, size: 64, color: AppColors.textSub),
              const SizedBox(height: 16),
              Text("담은 시술이 없습니다.", style: appFont(size: 16, color: AppColors.textSub)),
            ],
          )
      )
          : Column(
        children: [
          // 1. 선택된 시술 리스트 (스크롤 가능)
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(24),
              itemCount: cartItems.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                return Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))
                      ]
                  ),
                  child: Row(
                    children: [
                      // 작은 썸네일 아이콘
                      Container(
                        width: 40, height: 40,
                        decoration: BoxDecoration(color: AppColors.primaryPink, borderRadius: BorderRadius.circular(12)),
                        child: const Icon(Icons.check, color: AppColors.primaryPinkStrong),
                      ),
                      const SizedBox(width: 16),
                      // 시술명 및 가격
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(cartItems[index].title, style: appFont(size: 16, weight: FontWeight.w700)),
                            const SizedBox(height: 4),
                            Text(currencyFormat.format(cartItems[index].price), style: appFont(size: 14, color: AppColors.textSub)),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // 2. 최종 견적 요약 (영수증 스타일)
          Container(
            padding: const EdgeInsets.fromLTRB(24, 30, 24, 40),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, -5))],
            ),
            child: Column(
              children: [
                _buildRow("총 시술 금액", currencyFormat.format(subtotal)),
                const SizedBox(height: 12),
                _buildRow("예상 세금 환급금", "- ${currencyFormat.format(taxRefundEstimate)}", isHighlight: true),

                const Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Divider(color: AppColors.background, thickness: 2)
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("최종 예상 금액", style: appFont(size: 18, weight: FontWeight.w800)),
                    Text(currencyFormat.format(finalPrice),
                        style: appFont(size: 24, weight: FontWeight.w800, color: AppColors.primaryPinkStrong)),
                  ],
                ),
                const SizedBox(height: 24),

                // 견적 저장 버튼
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () {
                      // TODO: Supabase 저장 로직
                      ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("견적서가 저장되었습니다!", style: appFont(color: Colors.white)),
                            backgroundColor: AppColors.textMain,
                          )
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.textMain, // 확정 버튼은 진한색
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      elevation: 0,
                    ),
                    child: Text("견적서 저장하기", style: appFont(size: 16, color: Colors.white, weight: FontWeight.w700)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value, {bool isHighlight = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: appFont(size: 16, color: AppColors.textSub)),
        Text(value, style: appFont(size: 16, weight: FontWeight.w600, color: isHighlight ? AppColors.secondaryGreenStrong : AppColors.textMain)),
      ],
    );
  }
}
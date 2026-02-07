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

    int subtotal = ref.read(cartProvider.notifier).totalPrice;
    int taxRefund = (subtotal * 0.08).round(); // 8% 환급 가정
    int total = subtotal - taxRefund;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text("나의 견적서", style: appFont(size: 18, weight: FontWeight.w700)),
        backgroundColor: AppColors.background,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline, color: AppColors.textGray),
            onPressed: () => ref.read(cartProvider.notifier).clearCart(),
          )
        ],
      ),
      body: cartItems.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.receipt_long_outlined, size: 60, color: AppColors.textLight),
            const SizedBox(height: 16),
            Text("담은 시술이 없습니다.", style: appFont(size: 16, color: AppColors.textGray)),
          ],
        ),
      )
          : Column(
        children: [
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(24),
              itemCount: cartItems.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final item = cartItems[index];
                return Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 48, height: 48,
                        decoration: BoxDecoration(color: AppColors.pinkSoft, borderRadius: BorderRadius.circular(12)),
                        child: const Icon(Icons.spa, color: AppColors.pinkDeep),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.title, style: appFont(size: 16, weight: FontWeight.w700)),
                            Text(currencyFormat.format(item.price), style: appFont(size: 14, color: AppColors.textGray)),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, size: 18, color: AppColors.textLight),
                        onPressed: () => ref.read(cartProvider.notifier).removeFromCart(item),
                      )
                    ],
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: Column(
              children: [
                _buildSummaryRow("총 시술 금액", currencyFormat.format(subtotal)),
                const SizedBox(height: 12),
                _buildSummaryRow("예상 세금 환급 (Tax Refund)", "- ${currencyFormat.format(taxRefund)}", isColor: true),
                const Divider(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("최종 예상 금액", style: appFont(size: 18, weight: FontWeight.w700)),
                    Text(currencyFormat.format(total), style: appFont(size: 24, weight: FontWeight.w800, color: AppColors.pinkDeep)),
                  ],
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () {}, // Supabase 저장 로직 연결
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.textBlack,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: Text("견적서 저장하기", style: appFont(color: Colors.white, weight: FontWeight.w700)),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isColor = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: appFont(color: AppColors.textGray)),
        Text(value, style: appFont(weight: FontWeight.w600, color: isColor ? AppColors.greenDeep : AppColors.textBlack)),
      ],
    );
  }
}
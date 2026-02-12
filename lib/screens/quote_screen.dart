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
    int taxRefund = (subtotal * 0.08).round();
    int total = subtotal - taxRefund;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text("나의 견적서", style: appFont(size: 18, weight: FontWeight.w700)),
        backgroundColor: AppColors.background,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline, color: AppColors.textSub),
            onPressed: () => ref.read(cartProvider.notifier).clearCart(),
          )
        ],
      ),
      body: cartItems.isEmpty
          ? Center(child: Text("담은 시술이 없습니다.", style: appFont(color: AppColors.textSub)))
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
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 48, height: 48,
                        decoration: BoxDecoration(color: AppColors.primaryPink, borderRadius: BorderRadius.circular(12)),
                        child: const Icon(Icons.spa, color: AppColors.primaryPinkStrong),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.title, style: appFont(size: 16, weight: FontWeight.w700)),
                            Text(currencyFormat.format(item.price), style: appFont(size: 14, color: AppColors.textSub)),
                          ],
                        ),
                      ),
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
                _buildRow("총 시술 금액", currencyFormat.format(subtotal)),
                const SizedBox(height: 12),
                _buildRow("예상 환급금", "- ${currencyFormat.format(taxRefund)}", isColor: true),
                const Divider(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("최종 예상 금액", style: appFont(size: 18, weight: FontWeight.w700)),
                    Text(currencyFormat.format(total), style: appFont(size: 24, weight: FontWeight.w800, color: AppColors.primaryPinkStrong)),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value, {bool isColor = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: appFont(color: AppColors.textSub)),
        Text(value, style: appFont(weight: FontWeight.w600, color: isColor ? AppColors.secondaryGreenStrong : AppColors.textMain)),
      ],
    );
  }
}
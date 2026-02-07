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
    int taxRefundEstimate = (subtotal * 0.07).round(); // 대략 7~8% 환급
    int finalPrice = subtotal - taxRefundEstimate;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text("Estimated Quote", style: tossStyle(size: 18, weight: FontWeight.w700)),
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.textDark,
        elevation: 0,
        actions: [
          // 장바구니 비우기
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () {
              ref.read(cartProvider.notifier).clearCart();
              Navigator.pop(context);
            },
          )
        ],
      ),
      body: cartItems.isEmpty
          ? Center(child: Text("Cart is empty", style: tossStyle()))
          : Column(
        children: [
          // 1. 선택된 시술 리스트
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(16)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(cartItems[index].title, style: tossStyle(weight: FontWeight.w600)),
                      Text(currencyFormat.format(cartItems[index].price), style: tossStyle(weight: FontWeight.w600)),
                    ],
                  ),
                );
              },
            ),
          ),

          // 2. 견적 요약 (영수증 스타일)
          Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20, offset: Offset(0, -5))],
            ),
            child: Column(
              children: [
                _buildRow("Subtotal", currencyFormat.format(subtotal)),
                const SizedBox(height: 12),
                _buildRow("Tax Refund (Est.)", "- ${currencyFormat.format(taxRefundEstimate)}", isHighlight: true),
                const Padding(padding: EdgeInsets.symmetric(vertical: 16), child: Divider()),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Total Estimated", style: tossStyle(size: 20, weight: FontWeight.w800)),
                    Text(currencyFormat.format(finalPrice), style: tossStyle(size: 24, weight: FontWeight.w800, color: AppColors.primaryPinkStrong)),
                  ],
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () {
                      // TODO: Supabase 'quotes' 테이블에 저장하는 로직 추가
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Quote Saved!")));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.textDark, // 결제/확정 버튼은 진하게
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: Text("Save Quote", style: tossStyle(size: 18, color: AppColors.white, weight: FontWeight.w700)),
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
        Text(label, style: tossStyle(size: 16, color: AppColors.textGray)),
        Text(value, style: tossStyle(size: 16, weight: FontWeight.w600, color: isHighlight ? AppColors.secondaryGreenStrong : AppColors.textDark)),
      ],
    );
  }
}
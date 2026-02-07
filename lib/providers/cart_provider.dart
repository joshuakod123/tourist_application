import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/treatment.dart';

// 장바구니 상태 관리자
class CartNotifier extends StateNotifier<List<Treatment>> {
  CartNotifier() : super([]);

  void addToCart(Treatment item) {
    state = [...state, item];
  }

  void removeFromCart(Treatment item) {
    state = state.where((element) => element.id != item.id).toList();
  }

  void clearCart() {
    state = [];
  }

  int get totalPrice => state.fold(0, (sum, item) => sum + item.price);
}

// 전역 변수처럼 사용할 Provider 선언
final cartProvider = StateNotifierProvider<CartNotifier, List<Treatment>>((ref) {
  return CartNotifier();
});
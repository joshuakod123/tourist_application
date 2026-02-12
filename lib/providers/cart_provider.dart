import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/treatment.dart';

// 장바구니 로직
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

// 전역 Provider
final cartProvider = StateNotifierProvider<CartNotifier, List<Treatment>>((ref) {
  return CartNotifier();
});
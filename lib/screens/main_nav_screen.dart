import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'home_screen.dart';
import 'quote_screen.dart';
import '../theme/app_theme.dart';
import '../providers/cart_provider.dart';

class MainNavScreen extends ConsumerStatefulWidget {
  const MainNavScreen({super.key});

  @override
  ConsumerState<MainNavScreen> createState() => _MainNavScreenState();
}

class _MainNavScreenState extends ConsumerState<MainNavScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const Center(child: Text("시술 검색 (준비중)")),
    const QuoteScreen(),
    const Center(child: Text("내 정보 (준비중)")),
  ];

  @override
  Widget build(BuildContext context) {
    final cartCount = ref.watch(cartProvider).length;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05), // 부드러운 그림자
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          child: BottomNavigationBar(
            backgroundColor: Colors.white,
            elevation: 0,
            currentIndex: _selectedIndex,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: AppColors.textMain,
            unselectedItemColor: AppColors.textLight,
            selectedLabelStyle: appFont(size: 11, weight: FontWeight.w700),
            unselectedLabelStyle: appFont(size: 11, weight: FontWeight.w500),
            onTap: (index) => setState(() => _selectedIndex = index),
            items: [
              const BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: '홈'),
              const BottomNavigationBarItem(icon: Icon(Icons.search_rounded), label: '찾기'),
              BottomNavigationBarItem(
                icon: Badge(
                  isLabelVisible: cartCount > 0,
                  label: Text(cartCount.toString()),
                  backgroundColor: AppColors.primaryPinkStrong,
                  child: const Icon(Icons.receipt_long_rounded),
                ),
                label: '견적서',
              ),
              const BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: '내 정보'),
            ],
          ),
        ),
      ),
    );
  }
}
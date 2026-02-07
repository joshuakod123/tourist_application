import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// 프로젝트 이름(tourist_app)이 맞는지 확인하세요. 다르면 import 경로를 수정해야 합니다.
import 'package:tourist_app/main.dart';

void main() {
  testWidgets('App rendering smoke test', (WidgetTester tester) async {
    // 1. 앱 실행 (ProviderScope 필요)
    await tester.pumpWidget(
      const ProviderScope(child: KBeautyApp()),
    );

    // 2. 앱이 정상적으로 켜지는지 확인 (K-Beauty 텍스트 찾기)
    expect(find.text('K-Beauty'), findsOneWidget);
  });
}
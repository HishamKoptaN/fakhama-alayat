import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'test_helpers.dart';

void main() {
  testWidgets('زر مشاركة المنتج ينسخ رابط المنتج', (
    WidgetTester tester,
  ) async {
    String? copied;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (
          MethodCall call,
        ) async {
          if (call.method == 'Clipboard.setData') {
            copied =
                (call.arguments as Map<Object?, Object?>)['text'] as String?;
          }
          return null;
        });
    addTearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, null);
    });

    await pumpHome(tester);

    await tester.scrollUntilVisible(
      find.text('الكتالوج'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('التفاصيل').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('التفاصيل').first);
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('نسخ رابط المنتج'));
    await tester.pumpAndSettle();

    expect(copied, isNotNull);
    expect(copied, contains('product=cottonil-men-boxer'));
    expect(find.text('تم نسخ رابط المنتج'), findsOneWidget);
  });
}

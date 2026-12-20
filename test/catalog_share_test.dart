import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'test_helpers.dart';

void main() {
  testWidgets('زر نسخ الرابط ينسخ رابط الفلاتر الحالي', (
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
      find.byTooltip('نسخ رابط الفلاتر'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('نسخ رابط الفلاتر'));
    await tester.pumpAndSettle();

    expect(copied, isNotNull);
    expect(copied, contains('fakhama'));
    expect(find.text('تم نسخ رابط الفلاتر'), findsOneWidget);
  });

  testWidgets('زر عرض كل المنتجات يعيد الكتالوج بعد بحث بلا نتائج', (
    WidgetTester tester,
  ) async {
    await pumpHome(tester);

    await tester.scrollUntilVisible(
      find.text('الكتالوج'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'كلمة غير موجودة');
    await tester.pumpAndSettle();

    expect(find.text('عرض كل المنتجات'), findsOneWidget);

    await tester.tap(find.text('عرض كل المنتجات'));
    await tester.pumpAndSettle();

    expect(find.text('بوكسر قطن رجالي'), findsOneWidget);
  });
}

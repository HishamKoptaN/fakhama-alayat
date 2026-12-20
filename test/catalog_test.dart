import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'test_helpers.dart';

void main() {
  testWidgets('فتح تفاصيل منتج من الكتالوج ثم إغلاق الحوار', (
    WidgetTester tester,
  ) async {
    await pumpHome(tester);

    await tester.tap(find.text('تصفح الكتالوج'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('بوكسر قطن رجالي'));
    await tester.pumpAndSettle();

    expect(find.text('استفسر الآن'), findsOneWidget);
    expect(find.text('إغلاق'), findsOneWidget);

    await tester.tap(find.text('إغلاق'));
    await tester.pumpAndSettle();

    expect(find.text('إغلاق'), findsNothing);
  });

  testWidgets('البحث في الكتالوج ثم مسح الفلاتر يعيد كل المنتجات', (
    WidgetTester tester,
  ) async {
    await pumpHome(tester);

    await tester.tap(find.text('تصفح الكتالوج'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'دايس');
    await tester.pumpAndSettle();

    expect(find.text('بوكسر قطن رجالي'), findsNothing);
    expect(find.text('بوكسر دايس رجالي'), findsOneWidget);
    expect(find.text('مسح كل الفلاتر'), findsOneWidget);

    await tester.tap(find.text('مسح كل الفلاتر'));
    await tester.pumpAndSettle();

    expect(find.text('بوكسر قطن رجالي'), findsOneWidget);
  });
}

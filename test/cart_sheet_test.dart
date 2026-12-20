import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'test_helpers.dart';

void main() {
  testWidgets('إضافة منتج للسلة تظهر في نافذة السلة', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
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

    await tester.tap(find.text('أضف للسلة'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('إغلاق'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('السلة'));
    await tester.pumpAndSettle();

    expect(find.text('سلة الطلبات'), findsOneWidget);
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.text('بوكسر قطن رجالي'), findsWidgets);
  });

  testWidgets('مسح السلة يفرغها من النافذة', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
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
    await tester.tap(find.text('أضف للسلة'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('إغلاق'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('السلة'));
    await tester.pumpAndSettle();

    expect(find.text('مسح السلة'), findsOneWidget);
    await tester.tap(find.text('مسح السلة'));
    await tester.pumpAndSettle();

    expect(find.textContaining('السلة فارغة'), findsOneWidget);
  });
}

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'test_helpers.dart';

void main() {
  testWidgets('حفظ منتج في المفضلة يظهر في النافذة ويمكن إزالته', (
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

    await tester.ensureVisible(find.byTooltip('حفظ في المفضلة').first);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('حفظ في المفضلة').first);
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('المفضلة'));
    await tester.pumpAndSettle();

    final Finder dialog = find.byType(AlertDialog);
    expect(dialog, findsOneWidget);
    expect(
      find.descendant(of: dialog, matching: find.text('بوكسر قطن رجالي')),
      findsOneWidget,
    );

    await tester.tap(
      find.descendant(of: dialog, matching: find.byTooltip('إزالة من المفضلة')),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('لا توجد منتجات محفوظة'), findsOneWidget);
  });

  testWidgets('الضغط على منتج في المفضلة يفتح تفاصيله', (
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

    await tester.ensureVisible(find.byTooltip('حفظ في المفضلة').first);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('حفظ في المفضلة').first);
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('المفضلة'));
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.text('بوكسر قطن رجالي'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('استفسر الآن'), findsOneWidget);
  });
}

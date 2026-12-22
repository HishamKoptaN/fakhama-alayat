import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'test_helpers.dart';

void main() {
  testWidgets('زر الإضافة في بطاقة المنتج يضيف إلى السلة', (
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

    await tester.ensureVisible(find.text('أضف').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('أضف').first);
    await tester.pumpAndSettle();

    expect(find.text('أُضيف المنتج إلى السلة'), findsOneWidget);

    await tester.tap(find.byTooltip('السلة'));
    await tester.pumpAndSettle();

    expect(find.text('سلة الطلبات'), findsOneWidget);
    expect(find.text('بوكسر قطن رجالي'), findsWidgets);
  });
}

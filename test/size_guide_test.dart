import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'test_helpers.dart';

void main() {
  testWidgets('زر دليل المقاسات يفتح الإرشادات', (WidgetTester tester) async {
    await pumpHome(tester);

    await tester.scrollUntilVisible(
      find.text('دليل المقاسات'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('دليل المقاسات'));
    await tester.pumpAndSettle();

    expect(find.textContaining('قِس الصدر'), findsOneWidget);
  });
}

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fakhama_alayat/main.dart';

void main() {
  testWidgets('فتح رابط فيه فلاتر يطبقها على الكتالوج', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      FakhamaAlayatApp(
        initialUri: Uri.parse(
          'https://site.dev/?brand=cottonil&q=%D8%A8%D9%88%D9%83%D8%B3%D8%B1',
        ),
      ),
    );
    await tester.pumpAndSettle();

    final ChoiceChip brandChip = tester.widget<ChoiceChip>(
      find.widgetWithText(ChoiceChip, 'قطنيل'),
    );
    expect(brandChip.selected, isTrue);

    final TextField searchField = tester.widget<TextField>(
      find.byType(TextField),
    );
    expect(searchField.controller?.text, 'بوكسر');

    expect(find.text('بوكسر قطن رجالي'), findsOneWidget);
    expect(find.text('بوكسر دايس رجالي'), findsNothing);
  });

  testWidgets('فتح رابط منتج يعرض نافذة تفاصيله', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      FakhamaAlayatApp(
        initialUri: Uri.parse('https://site.dev/?product=cottonil-men-boxer'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('استفسر الآن'), findsOneWidget);
    expect(find.text('إغلاق'), findsOneWidget);
  });
}

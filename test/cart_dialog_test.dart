import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fakhama_alayat/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('السلة تظهر كحوار على الشاشة الواسعة', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    tester.view.physicalSize = const Size(800, 600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      const FakhamaAlayatApp(designSize: Size(800, 600)),
    );
    await tester.pump();

    await tester.scrollUntilVisible(
      find.text('بوكسر قطن رجالي'),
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

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.byType(BottomSheet), findsNothing);

    expect(find.text('مسح السلة'), findsOneWidget);
    await tester.tap(find.text('مسح السلة'));
    await tester.pumpAndSettle();

    expect(find.textContaining('السلة فارغة'), findsOneWidget);
  });
}

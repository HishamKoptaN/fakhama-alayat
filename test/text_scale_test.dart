import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fakhama_alayat/main.dart';

void main() {
  testWidgets('الصفحة تتحمل تكبير الخط 130%', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
      tester.platformDispatcher.clearTextScaleFactorTestValue();
    });

    await tester.pumpWidget(const FakhamaAlayatApp());
    await tester.pump();

    // تمرير الصفحة كاملة حتى يُخطَّط كل المحتوى.
    await tester.scrollUntilVisible(
      find.text('تواصل معنا'),
      400,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    expect(find.text('تواصل معنا'), findsOneWidget);
  });
}

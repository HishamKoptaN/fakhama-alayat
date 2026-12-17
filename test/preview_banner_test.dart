import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fakhama_alayat/main.dart';

void main() {
  testWidgets('شريط المعاينة يظهر ما دامت بيانات التواصل مؤقتة', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const FakhamaAlayatApp());
    await tester.pump();

    expect(
      find.text('نسخة معاينة: أرقام التواصل مؤقتة وتُستكمل من المحل.'),
      findsOneWidget,
    );
  });
}

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fakhama_alayat/config/brand_gradient.dart';
import 'package:fakhama_alayat/main.dart';

void main() {
  testWidgets('الوضع الليلي يتبع إعداد النظام', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
      tester.platformDispatcher.clearPlatformBrightnessTestValue();
    });

    await tester.pumpWidget(const FakhamaAlayatApp());
    await tester.pump();

    final BuildContext context = tester.element(find.text('تصفح الكتالوج'));
    expect(Theme.of(context).brightness, Brightness.dark);
    expect(Theme.of(context).extension<BrandGradient>(), isNotNull);
  });
}

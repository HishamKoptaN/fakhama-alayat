import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fakhama_alayat/config/brand_gradient.dart';
import 'package:fakhama_alayat/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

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

  testWidgets('قائمة المظهر تبدل الوضع وتحفظه', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const FakhamaAlayatApp());
    await tester.pumpAndSettle();

    expect(
      Theme.of(tester.element(find.text('تصفح الكتالوج'))).brightness,
      Brightness.light,
    );

    await tester.tap(find.byTooltip('المظهر'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('داكن'));
    await tester.pumpAndSettle();

    expect(
      Theme.of(tester.element(find.text('تصفح الكتالوج'))).brightness,
      Brightness.dark,
    );

    final SharedPreferences preferences =
        await SharedPreferences.getInstance();
    expect(preferences.getString('theme_mode'), 'dark');
  });
}

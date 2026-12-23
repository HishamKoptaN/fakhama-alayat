import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fakhama_alayat/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  for (final double scale in <double>[1.3, 1.6, 2.0]) {
    testWidgets('الصفحة تتحمل تكبير الخط ${(scale * 100).round()}%', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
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

  testWidgets('النوافذ تتحمل تكبير الخط 200%', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    tester.platformDispatcher.textScaleFactorTestValue = 2.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
      tester.platformDispatcher.clearTextScaleFactorTestValue();
    });

    await tester.pumpWidget(const FakhamaAlayatApp());
    await tester.pump();

    // دليل المقاسات.
    await tester.scrollUntilVisible(
      find.text('دليل المقاسات'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('دليل المقاسات'));
    await tester.pumpAndSettle();
    expect(find.textContaining('قِس الصدر'), findsOneWidget);
    await tester.tap(find.text('إغلاق'));
    await tester.pumpAndSettle();

    // السلة الفارغة.
    await tester.tap(find.byTooltip('السلة'));
    await tester.pumpAndSettle();
    expect(find.text('سلة الطلبات'), findsOneWidget);
    await tester.tapAt(const Offset(195, 20));
    await tester.pumpAndSettle();

    // حفظ منتج في المفضلة ثم عرضها.
    await tester.scrollUntilVisible(
      find.text('بوكسر قطن رجالي'),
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
    expect(find.text('بوكسر قطن رجالي'), findsWidgets);
    await tester.tap(find.text('إغلاق'));
    await tester.pumpAndSettle();

    // تفاصيل المنتج.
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
    expect(find.text('استفسر الآن'), findsOneWidget);

    // السلة ببند واحد.
    await tester.tap(find.text('أضف للسلة'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('إغلاق'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('السلة'));
    await tester.pumpAndSettle();
    expect(find.text('الكمية: 1'), findsOneWidget);
  });
}

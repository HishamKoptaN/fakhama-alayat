import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fakhama_alayat/features/home/present/views/widgets/cards/product_card.dart';
import 'package:fakhama_alayat/main.dart';

void main() {
  testWidgets('الصفحة الرئيسية تعرض الاسم والبطل والكتالوج', (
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

    expect(find.text('فخامة العياط'), findsWidgets);
    expect(find.text('تصفح الكتالوج'), findsOneWidget);

    await tester.tap(find.text('تصفح الكتالوج'));
    await tester.pumpAndSettle();

    expect(find.text('كل الماركات'), findsOneWidget);
    expect(find.text('بوكسر قطن رجالي'), findsOneWidget);
    expect(find.text('مسح كل الفلاتر'), findsNothing);
  });

  testWidgets('اختيار ماركة قطنيل يعرض منتجاتها فقط في الكتالوج', (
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

    await tester.scrollUntilVisible(find.text('ماركاتنا'), 300);
    await tester.pumpAndSettle();
    expect(find.text('ماركاتنا'), findsOneWidget);

    await tester.tap(find.text('تصفح منتجاتها').first);
    await tester.pumpAndSettle();

    expect(find.text('بوكسر قطن رجالي'), findsOneWidget);
    expect(find.text('بوكسر دايس رجالي'), findsNothing);
  });

  testWidgets('على الشاشة الواسعة تظهر أقسام الصفحة بدون فيض', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      const FakhamaAlayatApp(designSize: Size(1280, 800)),
    );
    await tester.pump();

    expect(find.text('فخامة العياط'), findsWidgets);
    expect(find.text('ماركاتنا'), findsOneWidget);
    expect(find.textContaining('Cottonil | DICE | Calvin Klein'), findsWidgets);
  });

  testWidgets('شبكة المنتجات تعطي البطاقات عرضاً مريحاً على الشاشات الضيقة', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(693, 679);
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
      find.text('الكتالوج'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    final Size cardSize = tester.getSize(find.byType(ProductCard).first);
    expect(cardSize.width, greaterThanOrEqualTo(200));
  });

  testWidgets('قائمة الصفحة تترك مساحة سفلية للزر العائم', (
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

    final ListView list = tester.widget<ListView>(find.byType(ListView).first);
    final EdgeInsetsGeometry? padding = list.padding;
    expect(padding, isNotNull);
    expect(
      padding!.resolve(TextDirection.rtl).bottom,
      greaterThanOrEqualTo(80),
    );
  });
}

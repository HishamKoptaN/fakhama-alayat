import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fakhama_alayat/features/home/data/catalog_data.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_product.dart';
import 'package:fakhama_alayat/features/home/present/cubit/catalog_cubit.dart';
import 'package:fakhama_alayat/features/home/present/views/widgets/cards/product_card.dart';

import 'test_helpers.dart';

void main() {
  testWidgets('فتح تفاصيل منتج من الكتالوج ثم إغلاق الحوار', (
    WidgetTester tester,
  ) async {
    await pumpHome(tester);

    await tester.tap(find.text('تصفح الكتالوج'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('بوكسر قطن رجالي'));
    await tester.pumpAndSettle();

    expect(find.text('استفسر الآن'), findsOneWidget);
    expect(find.text('إغلاق'), findsOneWidget);

    await tester.tap(find.text('إغلاق'));
    await tester.pumpAndSettle();

    expect(find.text('إغلاق'), findsNothing);
  });

  testWidgets('البحث في الكتالوج ثم مسح الفلاتر يعيد كل المنتجات', (
    WidgetTester tester,
  ) async {
    await pumpHome(tester);

    await tester.tap(find.text('تصفح الكتالوج'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'دايس');
    await tester.pumpAndSettle();

    expect(find.text('بوكسر قطن رجالي'), findsNothing);
    expect(find.text('بوكسر دايس رجالي'), findsOneWidget);
    expect(find.text('مسح كل الفلاتر'), findsOneWidget);

    await tester.tap(find.text('مسح كل الفلاتر'));
    await tester.pumpAndSettle();

    expect(find.text('بوكسر قطن رجالي'), findsOneWidget);
  });

  testWidgets('اختيار الترتيب بالأرخص يغير ترتيب البطاقات', (
    WidgetTester tester,
  ) async {
    await pumpHome(tester);

    await tester.scrollUntilVisible(
      find.text('الكتالوج'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('ترتيب المنتجات'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('الأرخص أولاً'));
    await tester.pumpAndSettle();

    expect(find.text('الترتيب: الأرخص أولاً'), findsOneWidget);

    final StoreProduct cheapest = sortProducts(
      catalogProducts,
      CatalogSort.priceAsc,
    ).first;
    expect(
      find.descendant(
        of: find.byType(ProductCard).first,
        matching: find.text(cheapest.name),
      ),
      findsOneWidget,
    );
  });

  testWidgets('البحث يتجاهل صيغة الهمزة في أسماء المنتجات', (
    WidgetTester tester,
  ) async {
    await pumpHome(tester);

    await tester.scrollUntilVisible(
      find.text('الكتالوج'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'اطفال');
    await tester.pumpAndSettle();

    expect(find.text('طقم أطفال قطن داخلي'), findsOneWidget);
  });
}

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fakhama_alayat/features/home/data/catalog_data.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_brand.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_product.dart';
import 'package:fakhama_alayat/features/home/present/views/widgets/cards/product_image.dart';

void main() {
  testWidgets('يعرض بديل العلامة عند غياب صورة المنتج', (
    WidgetTester tester,
  ) async {
    final StoreProduct product = catalogProducts.first;
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(390, 844),
        builder: (BuildContext context, Widget? child) {
          return MaterialApp(
            home: Scaffold(body: ProductImage(product: product)),
          );
        },
      ),
    );
    await tester.pump();

    expect(find.text(product.brand.latinLabel), findsOneWidget);
  });
}

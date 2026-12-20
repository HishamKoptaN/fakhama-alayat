import 'package:flutter_test/flutter_test.dart';
import 'package:fakhama_alayat/features/home/data/catalog_data.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_brand.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_category.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_product.dart';
import 'package:fakhama_alayat/features/home/present/cubit/catalog_cubit.dart';

void main() {
  test('ترتيب الاسم يعيد المنتجات أبجدياً', () {
    final List<StoreProduct> sorted = sortProducts(
      catalogProducts,
      CatalogSort.nameAsc,
    );
    for (int i = 1; i < sorted.length; i++) {
      expect(sorted[i - 1].name.compareTo(sorted[i].name) <= 0, isTrue);
    }
  });

  test('ترتيب السعر التصاعدي يضع مجهول السعر في النهاية', () {
    final List<StoreProduct> products = <StoreProduct>[
      ...catalogProducts,
      const StoreProduct(
        id: 'no-price',
        name: 'بدون سعر',
        brand: StoreBrand.dice,
        category: StoreCategory.men,
        sizes: 'M',
        description: 'منتج بلا سعر.',
      ),
    ];
    final List<StoreProduct> sorted = sortProducts(
      products,
      CatalogSort.priceAsc,
    );
    expect(sorted.last.id, 'no-price');
  });
}

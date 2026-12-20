import 'package:flutter_test/flutter_test.dart';
import 'package:fakhama_alayat/features/home/data/catalog_data.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_brand.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_category.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_product.dart';
import 'package:fakhama_alayat/features/home/present/cubit/catalog_cubit.dart';

void main() {
  test('بدون فلاتر يرجع كل منتجات الكتالوج', () {
    final List<StoreProduct> result = filterProducts(
      catalogProducts,
      const CatalogState(),
    );
    expect(result.length, catalogProducts.length);
  });

  test('الفلترة بالماركة ترجع منتجاتها فقط', () {
    final List<StoreProduct> result = filterProducts(
      catalogProducts,
      const CatalogState(brand: StoreBrand.dice),
    );
    expect(result, isNotEmpty);
    for (final StoreProduct product in result) {
      expect(product.brand, StoreBrand.dice);
    }
  });

  test('الفلترة بالقسم ترجع منتجاته فقط', () {
    final List<StoreProduct> result = filterProducts(
      catalogProducts,
      const CatalogState(category: StoreCategory.winter),
    );
    expect(result, isNotEmpty);
    for (final StoreProduct product in result) {
      expect(product.category, StoreCategory.winter);
    }
  });

  test('البحث النصي يطابق الاسم والماركة والقسم', () {
    final List<StoreProduct> result = filterProducts(
      catalogProducts,
      const CatalogState(query: 'كالفن'),
    );
    expect(result.length, calvinKleinSampleCount);
    for (final StoreProduct product in result) {
      expect(product.brand, StoreBrand.calvinKlein);
    }
  });

  test('البحث يتجاهل حالة الأحرف اللاتينية', () {
    final List<StoreProduct> result = filterProducts(
      catalogProducts,
      const CatalogState(query: 'dice'),
    );
    expect(result, isNotEmpty);
    for (final StoreProduct product in result) {
      expect(product.brand, StoreBrand.dice);
    }
  });

  test('البحث يوحّد صيغ الحروف العربية', () {
    final List<StoreProduct> withHamza = filterProducts(
      catalogProducts,
      const CatalogState(query: 'أطفال'),
    );
    final List<StoreProduct> withoutHamza = filterProducts(
      catalogProducts,
      const CatalogState(query: 'اطفال'),
    );
    expect(withHamza, isNotEmpty);
    expect(
      withoutHamza.map((StoreProduct p) => p.id),
      withHamza.map((StoreProduct p) => p.id),
    );
  });

  test('فلاتر مجمعة بدون نتائج ترجع قائمة فارغة', () {
    final List<StoreProduct> result = filterProducts(
      catalogProducts,
      const CatalogState(
        brand: StoreBrand.calvinKlein,
        category: StoreCategory.kids,
      ),
    );
    expect(result, isEmpty);
  });
}

const int calvinKleinSampleCount = 3;

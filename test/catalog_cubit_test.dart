import 'package:flutter_test/flutter_test.dart';
import 'package:fakhama_alayat/features/home/data/catalog_data.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_brand.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_category.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_product.dart';
import 'package:fakhama_alayat/features/home/present/cubit/catalog_cubit.dart';

void main() {
  group('filterProducts', () {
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
      expect(withoutHamza.map((StoreProduct p) => p.id), withHamza.map((StoreProduct p) => p.id));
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
  });

  group('CatalogCubit', () {
    test('اختيار ماركة ثم مسحها يرجع الحالة لبدون فلتر', () {
      final CatalogCubit cubit = CatalogCubit();
      cubit.selectBrand(StoreBrand.cottonil);
      expect(cubit.state.brand, StoreBrand.cottonil);
      cubit.selectBrand(null);
      expect(cubit.state.brand, isNull);
    });

    test('البحث يخزن النص بعد تنظيف المسافات', () {
      final CatalogCubit cubit = CatalogCubit();
      cubit.search('  بوكسر  ');
      expect(cubit.state.query, 'بوكسر');
    });

    test('مسح الفلاتر يرجع كل الحقول لقيمها الافتراضية', () {
      final CatalogCubit cubit = CatalogCubit();
      cubit.selectCategory(StoreCategory.men);
      cubit.search('دايس');
      cubit.clearFilters();
      expect(cubit.state.category, isNull);
      expect(cubit.state.query, '');
    });
  });
}

const int calvinKleinSampleCount = 3;

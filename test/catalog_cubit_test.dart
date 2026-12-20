import 'package:flutter_test/flutter_test.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_brand.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_category.dart';
import 'package:fakhama_alayat/features/home/present/cubit/catalog_cubit.dart';

void main() {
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
}

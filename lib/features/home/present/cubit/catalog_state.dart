part of 'catalog_cubit.dart';

// طرق ترتيب منتجات الكتالوج المعروضة.
enum CatalogSort { defaultOrder, nameAsc, priceAsc, priceDesc }

extension CatalogSortLabel on CatalogSort {
  String get arabicLabel {
    switch (this) {
      case .defaultOrder:
        return 'الافتراضي';
      case .nameAsc:
        return 'الاسم';
      case .priceAsc:
        return 'الأرخص أولاً';
      case .priceDesc:
        return 'الأغلى أولاً';
    }
  }
}

// حالة فلاتر الكتالوج: ماركة وقسم وكلمة بحث وترتيب، وكلها اختيارية.
class CatalogState {
  const CatalogState({
    this.brand,
    this.category,
    this.query = '',
    this.sort = CatalogSort.defaultOrder,
  });

  final StoreBrand? brand;
  final StoreCategory? category;
  final String query;
  final CatalogSort sort;

  // هل يوجد فلتر نشط واحد على الأقل؟
  bool get hasFilters {
    return brand != null || category != null || query.isNotEmpty;
  }

  static const Object _unset = Object();

  CatalogState copyWith({
    Object? brand = _unset,
    Object? category = _unset,
    String? query,
    CatalogSort? sort,
  }) {
    return CatalogState(
      brand: identical(brand, _unset) ? this.brand : brand as StoreBrand?,
      category: identical(category, _unset)
          ? this.category
          : category as StoreCategory?,
      query: query ?? this.query,
      sort: sort ?? this.sort,
    );
  }
}

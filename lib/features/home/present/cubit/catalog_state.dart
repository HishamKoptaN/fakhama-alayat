part of 'catalog_cubit.dart';

// حالة فلاتر الكتالوج: ماركة وقسم وكلمة بحث، وكلها اختيارية.
class CatalogState {
  const CatalogState({this.brand, this.category, this.query = ''});

  final StoreBrand? brand;
  final StoreCategory? category;
  final String query;

  // هل يوجد فلتر نشط واحد على الأقل؟
  bool get hasFilters {
    return brand != null || category != null || query.isNotEmpty;
  }

  static const Object _unset = Object();

  CatalogState copyWith({
    Object? brand = _unset,
    Object? category = _unset,
    String? query,
  }) {
    return CatalogState(
      brand: identical(brand, _unset) ? this.brand : brand as StoreBrand?,
      category: identical(category, _unset)
          ? this.category
          : category as StoreCategory?,
      query: query ?? this.query,
    );
  }
}

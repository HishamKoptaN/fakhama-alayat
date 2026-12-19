import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:fakhama_alayat/features/home/data/catalog_data.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_brand.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_category.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_product.dart';

part 'catalog_state.dart';

// إدارة فلاتر الكتالوج وحساب المنتجات المطابقة.
class CatalogCubit extends Cubit<CatalogState> {
  CatalogCubit([super.initialState = const CatalogState()]);

  void selectBrand(StoreBrand? brand) {
    emit(state.copyWith(brand: brand));
  }

  void selectCategory(StoreCategory? category) {
    emit(state.copyWith(category: category));
  }

  void search(String query) {
    emit(state.copyWith(query: query.trim()));
  }

  void clearFilters() {
    emit(const CatalogState());
  }

  void sortBy(CatalogSort sort) {
    emit(state.copyWith(sort: sort));
  }
}

// فلترة قائمة منتجات حسب حالة الفلاتر الحالية.
List<StoreProduct> filterProducts(
  List<StoreProduct> products,
  CatalogState state,
) {
  final String query = state.query.trim();
  final List<StoreProduct> result = <StoreProduct>[];
  for (final StoreProduct product in products) {
    if (state.brand != null && product.brand != state.brand) {
      continue;
    }
    if (state.category != null && product.category != state.category) {
      continue;
    }
    if (query.isNotEmpty && !_matchesQuery(product, query)) {
      continue;
    }
    result.add(product);
  }
  return result;
}

bool _matchesQuery(StoreProduct product, String query) {
  final String haystack = _normalizeSearchText(
    '${product.name} ${product.brand.arabicLabel} ${product.brand.latinLabel} ${product.category.arabicLabel} ${product.description}',
  );
  return haystack.contains(_normalizeSearchText(query));
}

// تطبيع نص البحث: توحيد الحروف العربية وإزالة التشكيل وتوحيد حالة الأحرف.
String _normalizeSearchText(String text) {
  return text
      .toLowerCase()
      .replaceAll(RegExp('[\u064B-\u065F\u0670]'), '')
      .replaceAll('أ', 'ا')
      .replaceAll('إ', 'ا')
      .replaceAll('آ', 'ا')
      .replaceAll('ة', 'ه')
      .replaceAll('ى', 'ي')
      .replaceAll('ؤ', 'و')
      .replaceAll('ئ', 'ي');
}

// المنتجات المطابقة لفلاتر الكتالوج الحالي مرتبة حسب اختيار المستخدم.
List<StoreProduct> catalogFilteredProducts(CatalogState state) {
  return sortProducts(filterProducts(catalogProducts, state), state.sort);
}

// ترتيب المنتجات حسب اختيار المستخدم، مع بقاء مجهولة السعر في النهاية.
List<StoreProduct> sortProducts(
  List<StoreProduct> products,
  CatalogSort sort,
) {
  final List<StoreProduct> sorted = List<StoreProduct>.of(products);
  switch (sort) {
    case .defaultOrder:
      break;
    case .nameAsc:
      sorted.sort(
        (StoreProduct a, StoreProduct b) => a.name.compareTo(b.name),
      );
    case .priceAsc:
      sorted.sort(
        (StoreProduct a, StoreProduct b) =>
            (a.price ?? double.infinity).compareTo(b.price ?? double.infinity),
      );
    case .priceDesc:
      sorted.sort(
        (StoreProduct a, StoreProduct b) =>
            (b.price ?? -1).compareTo(a.price ?? -1),
      );
  }
  return sorted;
}

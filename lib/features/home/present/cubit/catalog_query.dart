import '../../domain/entities/store_brand.dart';
import '../../domain/entities/store_category.dart';
import '../../domain/entities/store_product.dart';
import 'catalog_cubit.dart';

// قراءة وكتابة فلاتر الكتالوج في رابط الصفحة: brand وcategory وq.
class CatalogQuery {
  const CatalogQuery._();

  // استخراج حالة الفلاتر من رابط الصفحة، مع تجاهل القيم غير المعروفة.
  static CatalogState read(Uri uri) {
    final Map<String, String> params = uri.queryParameters;
    return CatalogState(
      brand: _brandByName(params['brand']),
      category: _categoryByName(params['category']),
      query: params['q'] ?? '',
      sort: _sortByName(params['sort']) ?? CatalogSort.defaultOrder,
    );
  }

  // إنتاج رابط جديد يحمل فلاتر الحالة الحالية، أو نظيفاً عند مسحها.
  static Uri write(Uri base, CatalogState state) {
    final Map<String, String> params = Map<String, String>.of(
      base.queryParameters,
    );
    _setOrRemove(params, 'brand', state.brand?.name);
    _setOrRemove(params, 'category', state.category?.name);
    _setOrRemove(params, 'q', state.query.trim());
    _setOrRemove(
      params,
      'sort',
      state.sort == CatalogSort.defaultOrder ? null : state.sort.name,
    );
    return _build(base, params);
  }

  // معرّف منتج مطلوب فتحه من الرابط إن وجد.
  static String? readProductId(Uri uri) {
    final String? id = uri.queryParameters['product'];
    return (id == null || id.isEmpty) ? null : id;
  }

  // رابط لمشاركة منتج محدد مع بقاء بقية الفلاتر.
  static Uri writeProductId(Uri base, String productId) {
    final Map<String, String> params = Map<String, String>.of(
      base.queryParameters,
    );
    params['product'] = productId;
    return _build(base, params);
  }

  static Uri _build(Uri base, Map<String, String> params) {
    final String query = Uri(queryParameters: params).query;
    return Uri(
      scheme: base.scheme,
      userInfo: base.userInfo.isEmpty ? null : base.userInfo,
      host: base.host.isEmpty ? null : base.host,
      port: base.hasPort ? base.port : null,
      path: base.path,
      query: query.isEmpty ? null : query,
      fragment: base.hasFragment ? base.fragment : null,
    );
  }

  static void _setOrRemove(
    Map<String, String> params,
    String key,
    String? value,
  ) {
    if (value == null || value.isEmpty) {
      params.remove(key);
    } else {
      params[key] = value;
    }
  }

  static StoreBrand? _brandByName(String? name) {
    if (name == null) {
      return null;
    }
    for (final StoreBrand brand in StoreBrand.values) {
      if (brand.name == name) {
        return brand;
      }
    }
    return null;
  }

  static StoreCategory? _categoryByName(String? name) {
    if (name == null) {
      return null;
    }
    for (final StoreCategory category in StoreCategory.values) {
      if (category.name == name) {
        return category;
      }
    }
    return null;
  }

  static CatalogSort? _sortByName(String? name) {
    if (name == null) {
      return null;
    }
    for (final CatalogSort sort in CatalogSort.values) {
      if (sort.name == name) {
        return sort;
      }
    }
    return null;
  }
}

// رسالة استفسار عن منتج مع رابط مباشر له على الصفحة الحالية.
String productInquiryMessage(StoreProduct product) {
  final Uri link = CatalogQuery.writeProductId(Uri.base, product.id);
  return '${product.inquiryMessage}\n$link';
}

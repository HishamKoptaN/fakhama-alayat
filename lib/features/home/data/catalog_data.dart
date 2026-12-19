import 'dart:convert';

import 'package:flutter/services.dart' show AssetBundle, rootBundle;

import 'package:fakhama_alayat/features/home/domain/entities/store_category.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_product.dart';

// كتالوج المحل المحمّل من ملف البيانات، ويُملأ عند بدء التشغيل.
List<StoreProduct> catalogProducts = <StoreProduct>[];

// تحليل محتوى ملف بيانات المنتجات إلى قائمة منتجات.
List<StoreProduct> parseCatalog(String raw) {
  final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
  return decoded
      .map(
        (dynamic item) => StoreProduct.fromJson(item as Map<String, dynamic>),
      )
      .toList();
}

// تحميل المنتجات من ملف assets/products.json عند الإقلاع.
Future<void> loadCatalog({AssetBundle? bundle}) async {
  final String raw = await (bundle ?? rootBundle).loadString(
    'assets/products.json',
  );
  catalogProducts = parseCatalog(raw);
}

// منتج واحد بمعرّفه إن وجد.
StoreProduct? productById(String id) {
  for (final StoreProduct product in catalogProducts) {
    if (product.id == id) {
      return product;
    }
  }
  return null;
}

// عدد منتجات قسم معين داخل الكتالوج الحالي.
int countByCategory(List<StoreProduct> products, StoreCategory category) {
  int count = 0;
  for (final StoreProduct product in products) {
    if (product.category == category) {
      count++;
    }
  }
  return count;
}

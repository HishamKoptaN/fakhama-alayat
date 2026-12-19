import 'dart:async';
import 'dart:io';

import 'package:fakhama_alayat/features/home/data/catalog_data.dart';

// تهيئة مشتركة لكل الاختبارات: تحميل كتالوج المنتجات قبل تشغيل أي ملف اختبار.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  catalogProducts = parseCatalog(File('assets/products.json').readAsStringSync());
  await testMain();
}

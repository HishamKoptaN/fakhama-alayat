import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fakhama_alayat/features/home/data/catalog_data.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_product.dart';

void main() {
  test('ملف بيانات المنتجات يُحلَّل بالكامل', () {
    final List<StoreProduct> products = parseCatalog(
      File('assets/products.json').readAsStringSync(),
    );
    expect(products, isNotEmpty);
    for (final StoreProduct product in products) {
      expect(product.id, isNotEmpty);
      expect(product.name, isNotEmpty);
    }
    expect(products.first.id, 'cottonil-men-boxer');
  });

  test('حقل الصورة الاختياري يُقرأ من JSON', () {
    final List<StoreProduct> products = parseCatalog(
      '[{"id":"p1","name":"منتج","brand":"dice","category":"men",'
      '"sizes":"M","description":"وصف",'
      '"imageUrl":"https://res.cloudinary.com/demo.jpg"}]',
    );
    expect(products.single.imageUrl, 'https://res.cloudinary.com/demo.jpg');
  });
}

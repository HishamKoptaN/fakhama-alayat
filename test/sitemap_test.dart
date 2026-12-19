import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('sitemap يغطي كل منتجات الكتالوج', () {
    final List<dynamic> products =
        jsonDecode(File('assets/products.json').readAsStringSync())
            as List<dynamic>;
    final String sitemap = File('web/sitemap.xml').readAsStringSync();
    expect(products, isNotEmpty);
    for (final dynamic item in products) {
      final String id = (item as Map<String, dynamic>)['id'] as String;
      expect(sitemap, contains('?product=$id'));
    }
  });
}

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_brand.dart';

void main() {
  test('اختصارات PWA تفتح ماركات موجودة', () {
    final Map<String, dynamic> manifest =
        jsonDecode(File('web/manifest.json').readAsStringSync())
            as Map<String, dynamic>;
    final List<dynamic> shortcuts =
        manifest['shortcuts'] as List<dynamic>? ?? <dynamic>[];
    expect(shortcuts, isNotEmpty);
    for (final dynamic item in shortcuts) {
      final String url = (item as Map<String, dynamic>)['url'] as String;
      final String? brand = Uri.parse(url).queryParameters['brand'];
      expect(brand, isNotNull, reason: url);
      expect(
        StoreBrand.values.any((StoreBrand value) => value.name == brand),
        isTrue,
        reason: url,
      );
    }
  });

  test('وسوم مشاركة الصفحة تحمل أبعاد الصورة', () {
    final String html = File('web/index.html').readAsStringSync();
    expect(html, contains('og:image:width'));
    expect(html, contains('og:image:height'));
  });
}

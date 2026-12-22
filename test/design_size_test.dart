import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fakhama_alayat/main.dart';

void main() {
  test('designSizeFor يختار المقاس حسب عرض الشاشة', () {
    expect(designSizeFor(const Size(390, 844)), const Size(390, 844));
    expect(designSizeFor(const Size(800, 600)), const Size(800, 600));
    expect(designSizeFor(const Size(1280, 800)), const Size(1280, 800));
  });
}

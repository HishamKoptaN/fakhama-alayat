import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fakhama_alayat/config/brand_gradient.dart';

void main() {
  test('copyWith يستبدل القيم المحددة فقط', () {
    const BrandGradient base = BrandGradient.brand;
    final BrandGradient changed = base.copyWith(
      start: const Color(0xFF000000),
    );
    expect(changed.start, const Color(0xFF000000));
    expect(changed.end, base.end);
    expect(changed.onColor, base.onColor);
  });

  test('lerp ينتج تدرجاً وسطاً ويعيد نفسه مع null', () {
    const BrandGradient first = BrandGradient(
      start: Color(0xFF000000),
      end: Color(0xFF000000),
      onColor: Color(0xFF000000),
    );
    const BrandGradient second = BrandGradient(
      start: Color(0xFFFFFFFF),
      end: Color(0xFFFFFFFF),
      onColor: Color(0xFFFFFFFF),
    );

    final BrandGradient mid = first.lerp(second, 0.5);
    expect(
      mid.start,
      Color.lerp(const Color(0xFF000000), const Color(0xFFFFFFFF), 0.5),
    );
    expect(first.lerp(null, 0.5), first);
  });
}

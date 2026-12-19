import 'package:material_ui/material_ui.dart';

// امتداد ثيم لتدرج العلامة الثابت في الوضعين الفاتح والداكن.
@immutable
class BrandGradient extends ThemeExtension<BrandGradient> {
  const BrandGradient({
    required this.start,
    required this.end,
    required this.onColor,
  });

  final Color start;
  final Color end;
  final Color onColor;

  static const BrandGradient brand = BrandGradient(
    start: Color(0xFF003DA5),
    end: Color(0xFF2F6FED),
    onColor: Color(0xFFFFFFFF),
  );

  @override
  BrandGradient copyWith({Color? start, Color? end, Color? onColor}) {
    return BrandGradient(
      start: start ?? this.start,
      end: end ?? this.end,
      onColor: onColor ?? this.onColor,
    );
  }

  @override
  BrandGradient lerp(ThemeExtension<BrandGradient>? other, double t) {
    if (other is! BrandGradient) {
      return this;
    }
    return BrandGradient(
      start: Color.lerp(start, other.start, t)!,
      end: Color.lerp(end, other.end, t)!,
      onColor: Color.lerp(onColor, other.onColor, t)!,
    );
  }
}

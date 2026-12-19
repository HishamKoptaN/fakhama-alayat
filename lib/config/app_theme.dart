import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'brand_gradient.dart';

// ألوان مستمدة من لوجو فخامة العياط: أزرق ملكي غامق على خلفية فاتحة.
final Color _brandBlue = Color(0xFF003DA5);
final Color _brandSkyReadableLight = Color(0xFF2A63D8);
final Color _brandSkyReadableDark = Color(0xFF8FB0FA);
final Color _brandSurface = Color(0xFFF4F7FF);

// الثيم الفاتح الافتراضي للموقع.
ThemeData buildAppTheme() {
  return _buildTheme(.light);
}

// الثيم الداكن المستخدم عندما يختار النظام الوضع الليلي.
ThemeData buildAppDarkTheme() {
  return _buildTheme(.dark);
}

ThemeData _buildTheme(Brightness brightness) {
  final bool isLight = brightness == .light;
  final ColorScheme base = ColorScheme.fromSeed(
    seedColor: _brandBlue,
    brightness: brightness,
  );
  final ColorScheme scheme = isLight
      ? base.copyWith(
          primary: _brandBlue,
          secondary: _brandSkyReadableLight,
          surface: _brandSurface,
          onPrimary: const Color(0xFFFFFFFF),
        )
      : base.copyWith(secondary: _brandSkyReadableDark);
  final Color surfaceColor = isLight ? _brandSurface : scheme.surface;
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: surfaceColor,
    textTheme: _buildTextTheme(),
    cardTheme: CardThemeData(elevation: 1, margin: .zero),
    extensions: <ThemeExtension<dynamic>>[BrandGradient.brand],
    appBarTheme: AppBarTheme(
      backgroundColor: surfaceColor,
      foregroundColor: scheme.primary,
      elevation: 0,
    ),
  );
}

TextTheme _buildTextTheme() {
  return TextTheme(
    displaySmall: TextStyle(fontSize: 34.sp, fontWeight: .bold),
    headlineMedium: TextStyle(fontSize: 27.sp, fontWeight: .bold),
    headlineSmall: TextStyle(fontSize: 21.sp, fontWeight: .w600),
    titleLarge: TextStyle(fontSize: 19.sp, fontWeight: .w600),
    titleMedium: TextStyle(fontSize: 16.sp, fontWeight: .w600),
    titleSmall: TextStyle(fontSize: 14.sp, fontWeight: .w600),
    bodyLarge: TextStyle(fontSize: 16.sp),
    bodyMedium: TextStyle(fontSize: 14.sp),
    bodySmall: TextStyle(fontSize: 12.sp),
    labelLarge: TextStyle(fontSize: 14.sp, fontWeight: .w600),
    labelMedium: TextStyle(fontSize: 12.sp, fontWeight: .w600),
  );
}

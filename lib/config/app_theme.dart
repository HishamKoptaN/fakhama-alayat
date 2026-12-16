import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// ألوان مستمدة من لوجو فخامة العياط: أزرق ملكي غامق على خلفية فاتحة.
final Color _brandBlue = Color(0xFF003DA5);
final Color _brandSky = Color(0xFF2F6FED);
final Color _brandSurface = Color(0xFFF4F7FF);

ThemeData buildAppTheme() {
  final ColorScheme scheme =
      ColorScheme.fromSeed(seedColor: _brandBlue, brightness: .light).copyWith(
        primary: _brandBlue,
        secondary: _brandSky,
        surface: _brandSurface,
        onPrimary: Color(0xFFFFFFFF),
      );
  final TextTheme textTheme = TextTheme(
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
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: _brandSurface,
    textTheme: textTheme,
    cardTheme: CardThemeData(elevation: 1, margin: .zero),
    appBarTheme: AppBarTheme(
      backgroundColor: _brandSurface,
      foregroundColor: scheme.primary,
      elevation: 0,
    ),
  );
}

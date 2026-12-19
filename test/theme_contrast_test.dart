import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fakhama_alayat/config/brand_gradient.dart';
import 'package:fakhama_alayat/main.dart';

void main() {
  testWidgets('ألوان الثيم الفاتح تحقق تباين النصوص وفق WCAG', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester);
    _expectReadablePairs(_themeOf(tester));
  });

  testWidgets('ألوان الثيم الداكن تحقق تباين النصوص وفق WCAG', (
    WidgetTester tester,
  ) async {
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
    await _pumpApp(tester);
    _expectReadablePairs(_themeOf(tester));
  });
}

Future<void> _pumpApp(WidgetTester tester) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(() {
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
  await tester.pumpWidget(const FakhamaAlayatApp());
  await tester.pump();
}

ThemeData _themeOf(WidgetTester tester) {
  return Theme.of(tester.element(find.text('تصفح الكتالوج')));
}

// نسبة التباين بين لونين وفق تعريف WCAG.
double contrastRatio(Color a, Color b) {
  final double first = a.computeLuminance();
  final double second = b.computeLuminance();
  final double lighter = first > second ? first : second;
  final double darker = first > second ? second : first;
  return (lighter + 0.05) / (darker + 0.05);
}

void _expectReadablePairs(ThemeData theme) {
  final ColorScheme scheme = theme.colorScheme;
  _expectContrast('onSurface على surface', scheme.onSurface, scheme.surface);
  _expectContrast('primary على surface', scheme.primary, scheme.surface);
  _expectContrast('secondary على surface', scheme.secondary, scheme.surface);
  _expectContrast('onPrimary على primary', scheme.onPrimary, scheme.primary);
  _expectContrast(
    'نص البطل على تدرج العلامة',
    BrandGradient.brand.onColor,
    BrandGradient.brand.start,
  );
}

void _expectContrast(String label, Color foreground, Color background) {
  final double ratio = contrastRatio(foreground, background);
  expect(ratio, greaterThanOrEqualTo(4.5), reason: '$label = $ratio');
}

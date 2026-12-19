import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fakhama_alayat/features/home/present/cubit/theme_mode_cubit.dart';
import 'package:material_ui/material_ui.dart' show ThemeMode;

void main() {
  test('اختيار المظهر يُحفظ ويُحمَّل بين الزيارات', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final ThemeModeCubit cubit = ThemeModeCubit();
    await cubit.load();
    expect(cubit.state, ThemeMode.system);

    await cubit.select(ThemeMode.dark);
    expect(cubit.state, ThemeMode.dark);

    final ThemeModeCubit reloaded = ThemeModeCubit();
    await reloaded.load();
    expect(reloaded.state, ThemeMode.dark);
  });
}

import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

// إدارة مظهر التطبيق: فاتح أو داكن أو حسب النظام، مع حفظ الاختيار محلياً.
class ThemeModeCubit extends Cubit<ThemeMode> {
  ThemeModeCubit() : super(ThemeMode.system);

  static const String storageKey = 'theme_mode';

  // تحميل الاختيار المحفوظ عند بدء التشغيل.
  Future<void> load() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    if (isClosed) {
      return;
    }
    final String? saved = preferences.getString(storageKey);
    if (saved == null) {
      return;
    }
    emit(
      ThemeMode.values.firstWhere(
        (ThemeMode mode) => mode.name == saved,
        orElse: () => ThemeMode.system,
      ),
    );
  }

  // تغيير المظهر وحفظه للزيارات القادمة.
  Future<void> select(ThemeMode mode) async {
    emit(mode);
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.setString(storageKey, mode.name);
  }
}

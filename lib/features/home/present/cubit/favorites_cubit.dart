import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

// إدارة المفضلة: معرّفات منتجات محفوظة محلياً وتبقى بين الزيارات.
class FavoritesCubit extends Cubit<Set<String>> {
  FavoritesCubit() : super(<String>{});

  static const String storageKey = 'favorite_product_ids';

  // تحميل المفضلة المحفوظة عند بدء التشغيل.
  Future<void> load() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    if (isClosed) {
      return;
    }
    emit(preferences.getStringList(storageKey)?.toSet() ?? <String>{});
  }

  // إضافة المنتج أو إزالته ثم حفظ القائمة.
  Future<void> toggle(String productId) async {
    final Set<String> next = Set<String>.of(state);
    if (!next.add(productId)) {
      next.remove(productId);
    }
    emit(next);
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.setStringList(storageKey, next.toList());
  }
}

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fakhama_alayat/features/home/present/cubit/favorites_cubit.dart';

void main() {
  test('إضافة المفضلة وإزالتها تُحفظ بين الزيارات', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final FavoritesCubit cubit = FavoritesCubit();
    await cubit.load();
    expect(cubit.state, isEmpty);

    await cubit.toggle('p1');
    expect(cubit.state, <String>{'p1'});

    final FavoritesCubit reloaded = FavoritesCubit();
    await reloaded.load();
    expect(reloaded.state, <String>{'p1'});

    await reloaded.toggle('p1');
    expect(reloaded.state, isEmpty);

    final FavoritesCubit afterRemove = FavoritesCubit();
    await afterRemove.load();
    expect(afterRemove.state, isEmpty);
  });
}

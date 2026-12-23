import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fakhama_alayat/features/home/present/cubit/cart_cubit.dart';

void main() {
  test('إضافة المنتجات وتعديل الكميات تُحفظ بين الزيارات', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final CartCubit cubit = CartCubit();
    await cubit.load();
    expect(cubit.state, isEmpty);

    await cubit.add('p1');
    await cubit.add('p1');
    await cubit.add('p2');
    expect(cubit.state, <String, int>{'p1': 2, 'p2': 1});
    expect(cubit.totalQuantity, 3);

    final CartCubit reloaded = CartCubit();
    await reloaded.load();
    expect(reloaded.state, <String, int>{'p1': 2, 'p2': 1});

    await reloaded.decrement('p1');
    expect(reloaded.state['p1'], 1);

    await reloaded.remove('p1');
    expect(reloaded.state.containsKey('p1'), isFalse);

    await reloaded.clear();
    expect(reloaded.state, isEmpty);

    final CartCubit afterClear = CartCubit();
    await afterClear.load();
    expect(afterClear.state, isEmpty);
  });

  test('رسالة الطلب تضم أسماء المنتجات والكميات والإجمالي', () {
    final String message = cartOrderMessage(<String, int>{
      'cottonil-men-boxer': 2,
    });
    expect(message, contains('بوكسر قطن رجالي'));
    expect(message, contains('2'));
    expect(message, contains('150'));
  });

  test('رسالة الطلب تضم الملاحظة عند كتابتها', () {
    final String message = cartOrderMessage(
      <String, int>{'cottonil-men-boxer': 1},
      note: '  مصر  ',
    );
    expect(message, contains('ملاحظة: مصر'));
  });

  test('رسالة الطلب تضم رابط الموقع عند توفره', () {
    final String message = cartOrderMessage(
      <String, int>{'cottonil-men-boxer': 1},
      siteUri: Uri.parse('https://fakhama-alayat-dev.web.app/catalog'),
    );
    expect(message, contains('من الموقع: https://fakhama-alayat-dev.web.app'));
  });

  test('إجمالي السلة يُحسب عند توفر الأسعار', () {
    expect(cartTotal(<String, int>{'cottonil-men-boxer': 2}), 150);
    expect(
      cartTotal(<String, int>{'cottonil-men-boxer': 1, 'unknown': 1}),
      isNull,
    );
  });
}

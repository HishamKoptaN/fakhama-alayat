import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:fakhama_alayat/features/home/data/catalog_data.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_brand.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_product.dart';

// إدارة سلة الطلبات: كمية لكل منتج، محفوظة محلياً بين الزيارات.
class CartCubit extends Cubit<Map<String, int>> {
  CartCubit() : super(<String, int>{});

  static const String storageKey = 'cart_items';

  // عدد القطع الكلي في السلة.
  int get totalQuantity {
    int total = 0;
    for (final int quantity in state.values) {
      total += quantity;
    }
    return total;
  }

  // تحميل السلة المحفوظة عند بدء التشغيل.
  Future<void> load() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    if (isClosed) {
      return;
    }
    final String? raw = preferences.getString(storageKey);
    if (raw == null || raw.isEmpty) {
      return;
    }
    final Map<String, dynamic> decoded =
        jsonDecode(raw) as Map<String, dynamic>;
    emit(
      decoded.map(
        (String id, dynamic quantity) => MapEntry(id, quantity as int),
      ),
    );
  }

  // زيادة كمية منتج أو إضافته أول مرة.
  Future<void> add(String productId) async {
    _update(productId, (state[productId] ?? 0) + 1);
    await _save();
  }

  // تقليل الكمية أو إزالة المنتج عند وصولها لواحد.
  Future<void> decrement(String productId) async {
    final int current = state[productId] ?? 0;
    if (current <= 1) {
      await remove(productId);
      return;
    }
    _update(productId, current - 1);
    await _save();
  }

  // إزالة منتج من السلة بالكامل.
  Future<void> remove(String productId) async {
    _update(productId, 0);
    await _save();
  }

  // إفراغ السلة بالكامل.
  Future<void> clear() async {
    emit(<String, int>{});
    await _save();
  }

  void _update(String productId, int quantity) {
    final Map<String, int> next = Map<String, int>.of(state);
    if (quantity <= 0) {
      next.remove(productId);
    } else {
      next[productId] = quantity;
    }
    emit(next);
  }

  Future<void> _save() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.setString(storageKey, jsonEncode(state));
  }
}

// إجمالي السلة بالجنيه، أو null إذا كان أي منتج بلا سعر.
num? cartTotal(Map<String, int> items) {
  num total = 0;
  for (final MapEntry<String, int> entry in items.entries) {
    final num? price = productById(entry.key)?.price;
    if (price == null) {
      return null;
    }
    total += price * entry.value;
  }
  return total;
}

// رسالة طلب واتساب من محتوى السلة الحالي مع ملاحظة ورابط الموقع إن توفروا.
String cartOrderMessage(
  Map<String, int> items, {
  String note = '',
  Uri? siteUri,
}) {
  final StringBuffer buffer = StringBuffer('أهلاً فخامة العياط، عايز أطلب:\n');
  int index = 1;
  for (final MapEntry<String, int> entry in items.entries) {
    final StoreProduct? product = productById(entry.key);
    final String name = product?.name ?? entry.key;
    final String brand = product == null ? '' : product.brand.latinLabel;
    buffer.writeln('$index) $name - $brand - الكمية: ${entry.value}');
    index++;
  }
  final String trimmedNote = note.trim();
  if (trimmedNote.isNotEmpty) {
    buffer.writeln('ملاحظة: $trimmedNote');
  }
  final num? total = cartTotal(items);
  if (total != null) {
    buffer.writeln('الإجمالي التقديري: ${total.toStringAsFixed(0)} جنيه');
  }
  final Uri? page = siteUri ?? _webPageUri();
  if (page != null) {
    buffer.writeln('من الموقع: ${page.origin}');
  }
  return buffer.toString().trimRight();
}

// رابط الصفحة الحالي إن كان موقع ويب وليس مسار ملف.
Uri? _webPageUri() {
  final Uri base = Uri.base;
  if (base.scheme != 'http' && base.scheme != 'https') {
    return null;
  }
  return base;
}

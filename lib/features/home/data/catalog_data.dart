import 'package:fakhama_alayat/features/home/domain/entities/store_category.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_product.dart';

import 'products/calvin_klein_products.dart';
import 'products/cottonil_products.dart';
import 'products/dice_products.dart';

// كتالوج المحل المبدئي: كل منتجات الماركات الثلاث في قائمة واحدة.
const List<StoreProduct> catalogProducts = <StoreProduct>[
  ...cottonilProducts,
  ...diceProducts,
  ...calvinKleinProducts,
];

// منتج واحد بمعرّفه إن وجد.
StoreProduct? productById(String id) {
  for (final StoreProduct product in catalogProducts) {
    if (product.id == id) {
      return product;
    }
  }
  return null;
}

// عدد منتجات قسم معين داخل الكتالوج الحالي.
int countByCategory(List<StoreProduct> products, StoreCategory category) {
  int count = 0;
  for (final StoreProduct product in products) {
    if (product.category == category) {
      count++;
    }
  }
  return count;
}

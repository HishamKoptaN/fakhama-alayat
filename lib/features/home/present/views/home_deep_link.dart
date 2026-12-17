import 'package:material_ui/material_ui.dart';

import 'package:fakhama_alayat/features/home/data/catalog_data.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_product.dart';
import 'package:fakhama_alayat/features/home/present/cubit/catalog_query.dart';

import 'home_sections.dart';
import 'widgets/dialogs/product_details_dialog.dart';

// تنفيذ ما يطلبه الرابط الابتدائي: فتح منتج أو النزول إلى الكتالوج بفلاتر.
class HomeDeepLinks {
  const HomeDeepLinks._();

  static void apply(BuildContext context, Uri uri, HomeSections sections) {
    final String? productId = CatalogQuery.readProductId(uri);
    if (productId != null) {
      final StoreProduct? product = productById(productId);
      if (product != null) {
        showProductDetails(context, product);
      }
      return;
    }
    if (CatalogQuery.read(uri).hasFilters) {
      sections.scrollTo(sections.catalog);
    }
  }
}

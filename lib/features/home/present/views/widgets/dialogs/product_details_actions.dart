import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:fakhama_alayat/core/utils/contact_actions.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_product.dart';
import 'package:fakhama_alayat/features/home/present/cubit/catalog_query.dart';

import 'add_to_cart_button.dart';
import 'product_share_button.dart';

// أزرار نافذة تفاصيل المنتج: مشاركة وإضافة للسلة واستفسار وإغلاق.
class ProductDetailsActions extends StatelessWidget {
  const ProductDetailsActions({super.key, required this.product});

  final StoreProduct product;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: .end,
      crossAxisAlignment: .center,
      spacing: 8.w,
      runSpacing: 8.h,
      children: <Widget>[
        ProductShareButton(productId: product.id),
        AddToCartButton(productId: product.id),
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: const Text('إغلاق'),
        ),
        FilledButton.icon(
          onPressed: () {
            openWhatsApp(message: productInquiryMessage(product));
          },
          icon: const FaIcon(FontAwesomeIcons.whatsapp),
          label: const Text('استفسر الآن'),
        ),
      ],
    );
  }
}

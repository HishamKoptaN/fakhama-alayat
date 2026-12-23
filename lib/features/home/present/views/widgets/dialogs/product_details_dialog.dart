import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:fakhama_alayat/core/utils/contact_actions.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_brand.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_category.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_product.dart';
import 'package:fakhama_alayat/features/home/present/cubit/cart_cubit.dart';
import 'package:fakhama_alayat/features/home/present/cubit/catalog_query.dart';

import '../cards/category_icon.dart';
import '../cards/product_image.dart';
import 'add_to_cart_button.dart';
import 'product_share_button.dart';

// فتح نافذة تفاصيل منتج واحد.
void showProductDetails(BuildContext context, StoreProduct product) {
  showDialog<void>(
    context: context,
    builder: (BuildContext dialogContext) {
      // النافذة مسار جديد خارج شجرة الصفحة، فنمرر كيوبت السلة صراحة.
      return BlocProvider<CartCubit>.value(
        value: context.read<CartCubit>(),
        child: ProductDetailsDialog(product: product),
      );
    },
  );
}

class ProductDetailsDialog extends StatelessWidget {
  const ProductDetailsDialog({super.key, required this.product});

  final StoreProduct product;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return AlertDialog(
      title: Text(product.name, style: textTheme.titleLarge),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: .min,
          crossAxisAlignment: .start,
          children: <Widget>[
            ProductImage(product: product, height: 140),
            SizedBox(height: 10.h),
            Row(
              children: <Widget>[
                FaIcon(
                  iconForCategory(product.category),
                  color: scheme.primary,
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    '${product.brand.arabicLabel} (${product.brand.latinLabel})',
                    maxLines: 1,
                    overflow: .ellipsis,
                    style: textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            Text(
              'القسم: ${product.category.arabicLabel}',
              style: textTheme.bodyLarge,
            ),
            SizedBox(height: 6.h),
            Text('المقاسات: ${product.sizes}', style: textTheme.bodyLarge),
            SizedBox(height: 6.h),
            Text(
              product.priceLabel ?? 'السعر والتوافر يُستفسران من المحل.',
              style: textTheme.bodyLarge?.copyWith(color: scheme.secondary),
            ),
            SizedBox(height: 10.h),
            Text(product.description, style: textTheme.bodyMedium),
          ],
        ),
      ),
      actions: <Widget>[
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

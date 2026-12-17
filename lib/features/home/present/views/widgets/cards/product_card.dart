import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:fakhama_alayat/core/utils/contact_actions.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_brand.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_category.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_product.dart';

import 'product_card_header.dart';
import 'favorite_button.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    required this.onDetails,
  });

  final StoreProduct product;
  final VoidCallback onDetails;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Card(
      clipBehavior: .antiAlias,
      child: InkWell(
        onTap: onDetails,
        child: Column(
          crossAxisAlignment: .stretch,
          children: <Widget>[
            ProductCardHeader(product: product),
            Padding(
              padding: .all(10.r),
              child: Column(
                crossAxisAlignment: .start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          product.name,
                          maxLines: 2,
                          overflow: .ellipsis,
                          style: textTheme.titleSmall,
                        ),
                      ),
                      FavoriteButton(productId: product.id),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    '${product.brand.arabicLabel} • ${product.category.arabicLabel}\nالمقاسات: ${product.sizes}',
                    maxLines: 2,
                    overflow: .ellipsis,
                    style: textTheme.bodySmall?.copyWith(color: scheme.primary),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    product.priceLabel ?? 'استفسر عن السعر والتوافر',
                    maxLines: 1,
                    overflow: .ellipsis,
                    style: textTheme.bodySmall?.copyWith(
                      color: scheme.secondary,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: FilledButton(
                          onPressed: onDetails,
                          child: const FittedBox(
                            fit: .scaleDown,
                            child: Text('التفاصيل'),
                          ),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            openWhatsApp(message: product.inquiryMessage);
                          },
                          child: const FittedBox(
                            fit: .scaleDown,
                            child: Text('استفسر'),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

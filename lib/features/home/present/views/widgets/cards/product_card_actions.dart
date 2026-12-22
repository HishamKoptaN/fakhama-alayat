import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:fakhama_alayat/features/home/domain/entities/store_product.dart';

import '../dialogs/add_to_cart_button.dart';

// أزرار بطاقة المنتج: التفاصيل والإضافة السريعة إلى السلة.
class ProductCardActions extends StatelessWidget {
  const ProductCardActions({
    super.key,
    required this.product,
    required this.onDetails,
  });

  final StoreProduct product;
  final VoidCallback onDetails;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          child: FilledButton(
            onPressed: onDetails,
            child: const FittedBox(fit: .scaleDown, child: Text('التفاصيل')),
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: AddToCartButton(productId: product.id, compact: true),
        ),
      ],
    );
  }
}

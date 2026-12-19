import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:fakhama_alayat/features/home/domain/entities/store_brand.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_product.dart';

import 'category_icon.dart';

// رأس بطاقة المنتج: تدرج بلون الماركة مع أيقونة القسم والاسم اللاتيني.
class ProductCardHeader extends StatelessWidget {
  const ProductCardHeader({super.key, required this.product});

  final StoreProduct product;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Container(
      height: 76.h * MediaQuery.textScalerOf(context).scale(1),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: .topRight,
          end: .bottomLeft,
          colors: <Color>[scheme.primary, scheme.secondary],
        ),
      ),
      child: Column(
        mainAxisAlignment: .center,
        children: <Widget>[
          FaIcon(
            iconForCategory(product.category),
            color: scheme.onPrimary,
            size: 28.r,
          ),
          SizedBox(height: 4.h),
          Text(
            product.brand.latinLabel,
            maxLines: 1,
            overflow: .ellipsis,
            style: textTheme.labelLarge?.copyWith(color: scheme.onPrimary),
          ),
        ],
      ),
    );
  }
}

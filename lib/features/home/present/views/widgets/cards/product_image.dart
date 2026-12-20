import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:fakhama_alayat/config/brand_gradient.dart';
import 'package:fakhama_alayat/core/utils/image_url.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_brand.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_product.dart';

import 'category_icon.dart';

// صورة المنتج إن وجدت، وإلا تدرج العلامة مع أيقونة القسم واسم الماركة.
class ProductImage extends StatelessWidget {
  const ProductImage({super.key, required this.product, this.height = 76});

  final StoreProduct product;
  final double height;

  @override
  Widget build(BuildContext context) {
    final BrandGradient brand =
        Theme.of(context).extension<BrandGradient>() ?? BrandGradient.brand;
    final String? imageUrl = product.imageUrl;
    if (imageUrl != null && imageUrl.isNotEmpty) {
      return CachedNetworkImage(
        imageUrl: optimizedImageUrl(imageUrl),
        height: height.h,
        width: double.infinity,
        fit: BoxFit.cover,
        placeholder: (BuildContext context, String url) {
          return _fallback(context, brand);
        },
        errorWidget: (BuildContext context, String url, Object error) {
          return _fallback(context, brand);
        },
      );
    }
    return _fallback(context, brand);
  }

  // البديل: تدرج العلامة مع أيقونة القسم واسم الماركة.
  Widget _fallback(BuildContext context, BrandGradient brand) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      height: height.h,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: .topRight,
          end: .bottomLeft,
          colors: <Color>[brand.start, brand.end],
        ),
      ),
      child: Column(
        mainAxisAlignment: .center,
        children: <Widget>[
          FaIcon(
            iconForCategory(product.category),
            color: brand.onColor,
            size: 28.r,
          ),
          SizedBox(height: 4.h),
          Text(
            product.brand.latinLabel,
            maxLines: 1,
            overflow: .ellipsis,
            style: textTheme.labelLarge?.copyWith(color: brand.onColor),
          ),
        ],
      ),
    );
  }
}

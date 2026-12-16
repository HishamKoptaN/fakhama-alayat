import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:fakhama_alayat/features/home/data/catalog_data.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_category.dart';

import '../cards/category_icon.dart';

// قسم الأقسام: الضغط على قسم يفلتر الكتالوج ويمرر لقسم المنتجات.
class CategoriesSection extends StatelessWidget {
  const CategoriesSection({super.key, required this.onCategoryTap});

  final ValueChanged<StoreCategory> onCategoryTap;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: .start,
      children: <Widget>[
        Text('تصفح حسب القسم', style: textTheme.headlineSmall),
        SizedBox(height: 4.h),
        Text(
          'تشكيلة للأسرة كلها من الرجالي حتى الشتوي.',
          style: textTheme.bodyMedium,
        ),
        SizedBox(height: 12.h),
        SingleChildScrollView(
          scrollDirection: .horizontal,
          child: Row(
            children: <Widget>[
              for (int i = 0; i < StoreCategory.values.length; i++) ...<Widget>[
                if (i > 0) SizedBox(width: 12.w),
                _CategoryTile(
                  category: StoreCategory.values[i],
                  count: countByCategory(
                    catalogProducts,
                    StoreCategory.values[i],
                  ),
                  onTap: onCategoryTap,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    required this.category,
    required this.count,
    required this.onTap,
  });

  final StoreCategory category;
  final int count;
  final ValueChanged<StoreCategory> onTap;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: 160.w,
      child: Card(
        child: InkWell(
          onTap: () {
            onTap(category);
          },
          child: Padding(
            padding: .all(14.r),
            child: Column(
              crossAxisAlignment: .start,
              children: <Widget>[
                FaIcon(
                  iconForCategory(category),
                  color: scheme.primary,
                  size: 26.r,
                ),
                SizedBox(height: 8.h),
                Text(category.arabicLabel, style: textTheme.titleMedium),
                SizedBox(height: 4.h),
                Text(category.description, style: textTheme.bodySmall),
                SizedBox(height: 6.h),
                Text(
                  'منتجات في الكتالوج: $count',
                  style: textTheme.bodySmall?.copyWith(color: scheme.secondary),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:fakhama_alayat/features/home/domain/entities/store_product.dart';
import 'package:fakhama_alayat/features/home/present/cubit/catalog_cubit.dart';

import '../dialogs/size_guide_dialog.dart';

import 'catalog_filters.dart';
import 'catalog_sort_field.dart';
import 'product_grid.dart';

// قسم الكتالوج كاملاً: عنوان وفلاتر وشبكة منتجات حسب حالة الكيوبت.
class CatalogSection extends StatelessWidget {
  const CatalogSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CatalogCubit, CatalogState>(
      builder: (BuildContext context, CatalogState state) {
        return _buildBody(context, state);
      },
    );
  }

  Widget _buildBody(BuildContext context, CatalogState state) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final List<StoreProduct> products = catalogFilteredProducts(state);
    return Column(
      crossAxisAlignment: .start,
      children: <Widget>[
        Wrap(
          alignment: .spaceBetween,
          crossAxisAlignment: .center,
          spacing: 8.w,
          children: <Widget>[
            Text('الكتالوج', style: textTheme.headlineSmall),
            Text(
              'منتجات ظاهرة: ${products.length}',
              style: textTheme.bodyMedium?.copyWith(color: scheme.secondary),
            ),
            CatalogSortField(
              sort: state.sort,
              onChanged: context.read<CatalogCubit>().sortBy,
            ),
            const SizeGuideButton(),
          ],
        ),
        SizedBox(height: 4.h),
        Text(
          'الأسعار والتوافر بتحديث المحل: استفسر من زر الاستفسار أو زورنا في العياط.',
          style: textTheme.bodyMedium,
        ),
        SizedBox(height: 12.h),
        CatalogFilters(state: state),
        SizedBox(height: 12.h),
        ProductGrid(products: products),
      ],
    );
  }
}

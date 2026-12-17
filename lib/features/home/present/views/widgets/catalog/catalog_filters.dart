import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:fakhama_alayat/features/home/domain/entities/store_brand.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_category.dart';
import 'package:fakhama_alayat/features/home/present/cubit/catalog_cubit.dart';
import 'package:fakhama_alayat/features/home/present/cubit/catalog_query.dart';

import 'catalog_search_field.dart';

// صفوف فلاتر الكتالوج: بحث وماركة وقسم ومسح الفلاتر.
class CatalogFilters extends StatelessWidget {
  const CatalogFilters({super.key, required this.state});

  final CatalogState state;

  @override
  Widget build(BuildContext context) {
    final CatalogCubit cubit = context.read<CatalogCubit>();
    final bool hasFilters = state.hasFilters;
    return Column(
      crossAxisAlignment: .start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(child: CatalogSearchField(onChanged: cubit.search)),
            SizedBox(width: 8.w),
            IconButton.filledTonal(
              tooltip: 'نسخ رابط الفلاتر',
              onPressed: () {
                _copyLink(context, cubit);
              },
              icon: const FaIcon(FontAwesomeIcons.link),
            ),
          ],
        ),
        SizedBox(height: 10.h),
        _brandChips(context),
        SizedBox(height: 8.h),
        _categoryChips(context),
        if (hasFilters) ...<Widget>[
          SizedBox(height: 8.h),
          TextButton.icon(
            onPressed: cubit.clearFilters,
            icon: const FaIcon(FontAwesomeIcons.xmark),
            label: const Text('مسح كل الفلاتر'),
          ),
        ],
      ],
    );
  }

  // نسخ رابط الصفحة الحالي بفلاتره إلى الحافظة.
  Future<void> _copyLink(BuildContext context, CatalogCubit cubit) async {
    final Uri link = CatalogQuery.write(Uri.base, cubit.state);
    await Clipboard.setData(ClipboardData(text: link.toString()));
    if (!context.mounted) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم نسخ رابط الفلاتر')),
    );
  }

  Widget _brandChips(BuildContext context) {
    final CatalogCubit cubit = context.read<CatalogCubit>();
    return SingleChildScrollView(
      scrollDirection: .horizontal,
      child: Row(
        children: <Widget>[
          ChoiceChip(
            label: const Text('كل الماركات'),
            selected: state.brand == null,
            onSelected: (bool selected) {
              cubit.selectBrand(null);
            },
          ),
          for (final StoreBrand brand in StoreBrand.values) ...<Widget>[
            SizedBox(width: 8.w),
            ChoiceChip(
              label: Text(brand.arabicLabel),
              selected: state.brand == brand,
              onSelected: (bool selected) {
                cubit.selectBrand(selected ? brand : null);
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _categoryChips(BuildContext context) {
    final CatalogCubit cubit = context.read<CatalogCubit>();
    return SingleChildScrollView(
      scrollDirection: .horizontal,
      child: Row(
        children: <Widget>[
          ChoiceChip(
            label: const Text('كل الأقسام'),
            selected: state.category == null,
            onSelected: (bool selected) {
              cubit.selectCategory(null);
            },
          ),
          for (final StoreCategory category
              in StoreCategory.values) ...<Widget>[
            SizedBox(width: 8.w),
            ChoiceChip(
              label: Text(category.arabicLabel),
              selected: state.category == category,
              onSelected: (bool selected) {
                cubit.selectCategory(selected ? category : null);
              },
            ),
          ],
        ],
      ),
    );
  }
}

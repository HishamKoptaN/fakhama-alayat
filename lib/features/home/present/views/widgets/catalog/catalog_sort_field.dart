import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:fakhama_alayat/features/home/present/cubit/catalog_cubit.dart';

// اختيار ترتيب منتجات الكتالوج من قائمة منسدلة.
class CatalogSortField extends StatelessWidget {
  const CatalogSortField({
    super.key,
    required this.sort,
    required this.onChanged,
  });

  final CatalogSort sort;
  final ValueChanged<CatalogSort> onChanged;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return PopupMenuButton<CatalogSort>(
      tooltip: 'ترتيب المنتجات',
      initialValue: sort,
      onSelected: onChanged,
      itemBuilder: (BuildContext context) {
        return <PopupMenuEntry<CatalogSort>>[
          for (final CatalogSort value in CatalogSort.values)
            PopupMenuItem<CatalogSort>(
              value: value,
              child: Text(value.arabicLabel),
            ),
        ];
      },
      child: Row(
        mainAxisSize: .min,
        children: <Widget>[
          FaIcon(FontAwesomeIcons.sort, size: 14.r, color: scheme.primary),
          SizedBox(width: 6.w),
          Flexible(
            child: Text(
              'الترتيب: ${sort.arabicLabel}',
              maxLines: 1,
              overflow: .ellipsis,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:fakhama_alayat/features/home/domain/entities/store_brand.dart';

// بطاقة ماركة واحدة: الاسم اللاتيني والعربي ووصف مختصر وزر تصفح.
class BrandCard extends StatelessWidget {
  const BrandCard({super.key, required this.info, required this.onTap});

  final BrandInfo info;
  final ValueChanged<StoreBrand> onTap;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: .all(16.r),
        child: Column(
          crossAxisAlignment: .start,
          children: <Widget>[
            Text(
              info.brand.latinLabel,
              style: textTheme.titleLarge?.copyWith(color: scheme.primary),
            ),
            SizedBox(height: 2.h),
            Text(info.brand.arabicLabel, style: textTheme.titleMedium),
            SizedBox(height: 8.h),
            Text(info.description, style: textTheme.bodyMedium),
            SizedBox(height: 10.h),
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: <Widget>[
                for (final String item in info.highlights)
                  Chip(label: Text(item)),
              ],
            ),
            SizedBox(height: 12.h),
            FilledButton.tonal(
              onPressed: () {
                onTap(info.brand);
              },
              child: const Text('تصفح منتجاتها'),
            ),
          ],
        ),
      ),
    );
  }
}

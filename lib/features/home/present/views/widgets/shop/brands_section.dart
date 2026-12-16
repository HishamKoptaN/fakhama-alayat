import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:fakhama_alayat/features/home/domain/entities/store_brand.dart';

import 'brand_card.dart';

// قسم الماركات الثلاث الظاهرة في لوجو المحل، والضغط على ماركة يفلتر الكتالوج.
class BrandsSection extends StatelessWidget {
  const BrandsSection({super.key, required this.onBrandTap});

  final ValueChanged<StoreBrand> onBrandTap;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: .start,
      children: <Widget>[
        Text('ماركاتنا', style: textTheme.headlineSmall),
        SizedBox(height: 4.h),
        Text(
          'اختر ماركة لعرض منتجاتها في الكتالوج بالأسفل.',
          style: textTheme.bodyMedium,
        ),
        SizedBox(height: 12.h),
        LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final bool isWide = constraints.maxWidth >= 700;
            final List<Widget> cards = <Widget>[
              for (final BrandInfo info in brandInfos)
                BrandCard(info: info, onTap: onBrandTap),
            ];
            if (!isWide) {
              return Column(
                children: <Widget>[
                  for (int i = 0; i < cards.length; i++) ...<Widget>[
                    if (i > 0) SizedBox(height: 12.h),
                    cards[i],
                  ],
                ],
              );
            }
            return Row(
              crossAxisAlignment: .start,
              children: <Widget>[
                for (int i = 0; i < cards.length; i++) ...<Widget>[
                  if (i > 0) SizedBox(width: 12.w),
                  Expanded(child: cards[i]),
                ],
              ],
            );
          },
        ),
      ],
    );
  }
}

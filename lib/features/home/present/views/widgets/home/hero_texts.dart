import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:fakhama_alayat/config/brand_gradient.dart';
import 'package:fakhama_alayat/config/store_config.dart';
import 'package:fakhama_alayat/core/utils/contact_actions.dart';

// نصوص قسم البطل: الاسم والوصف وشارة العنوان وأزرار التصفح والمتابعة.
class HeroTexts extends StatelessWidget {
  const HeroTexts({
    super.key,
    required this.isWide,
    required this.onBrowseProducts,
  });

  final bool isWide;
  final VoidCallback onBrowseProducts;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final BrandGradient brandGradient =
        Theme.of(context).extension<BrandGradient>() ?? BrandGradient.brand;
    final Color onGradient = brandGradient.onColor;
    return Column(
      crossAxisAlignment: isWide ? .start : .center,
      mainAxisSize: .min,
      children: <Widget>[
        Text(
          StoreConfig.storeName,
          textAlign: .center,
          style: textTheme.displaySmall?.copyWith(color: onGradient),
        ),
        SizedBox(height: 6.h),
        Text(
          StoreConfig.tagline,
          textAlign: .center,
          style: textTheme.titleLarge?.copyWith(color: onGradient),
        ),
        SizedBox(height: 10.h),
        Text(
          'ملابس داخلية وبيتي من قطنيل ودايس وكالفن كلاين للأسرة كلها، من قلب العياط.',
          textAlign: .center,
          style: textTheme.bodyLarge?.copyWith(color: onGradient),
        ),
        SizedBox(height: 12.h),
        Chip(
          avatar: FaIcon(FontAwesomeIcons.locationDot, color: scheme.primary),
          label: Text(StoreConfig.address),
          backgroundColor: scheme.surface,
          labelStyle: textTheme.bodyMedium?.copyWith(color: scheme.primary),
        ),
        SizedBox(height: 16.h),
        Wrap(
          alignment: .center,
          spacing: 12.w,
          runSpacing: 12.h,
          children: <Widget>[
            FilledButton.icon(
              onPressed: onBrowseProducts,
              style: FilledButton.styleFrom(
                backgroundColor: scheme.surface,
                foregroundColor: scheme.primary,
              ),
              icon: const FaIcon(FontAwesomeIcons.bagShopping),
              label: const Text('تصفح الكتالوج'),
            ),
            OutlinedButton.icon(
              onPressed: () {
                openFacebook();
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: onGradient,
                side: BorderSide(color: onGradient),
              ),
              icon: const FaIcon(FontAwesomeIcons.facebook),
              label: const Text('فيسبوك'),
            ),
          ],
        ),
      ],
    );
  }
}

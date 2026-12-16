import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'hero_texts.dart';

// قسم البطل أعلى الصفحة: اللوجو بجانب النصوص في الشاشات الواسعة وتحتهما في الموبايل.
class HeroSection extends StatelessWidget {
  const HeroSection({super.key, required this.onBrowseProducts});

  final VoidCallback onBrowseProducts;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool isWide = constraints.maxWidth >= 700;
        return _buildHero(context, isWide);
      },
    );
  }

  Widget _buildHero(BuildContext context, bool isWide) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final Widget logo = ClipRRect(
      borderRadius: .circular(16.r),
      child: Image.asset('assets/logo.jpg', height: 170.h, fit: .cover),
    );
    final Widget texts = HeroTexts(
      isWide: isWide,
      onBrowseProducts: onBrowseProducts,
    );
    return Container(
      padding: .all(20.r),
      decoration: BoxDecoration(
        borderRadius: .circular(20.r),
        gradient: LinearGradient(
          begin: .topRight,
          end: .bottomLeft,
          colors: <Color>[scheme.primary, scheme.secondary],
        ),
      ),
      child: isWide
          ? Row(
              children: <Widget>[
                Expanded(child: texts),
                SizedBox(width: 20.w),
                logo,
              ],
            )
          : Column(
              children: <Widget>[
                logo,
                SizedBox(height: 16.h),
                texts,
              ],
            ),
    );
  }
}

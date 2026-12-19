import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:fakhama_alayat/config/brand_gradient.dart';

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
    final BrandGradient brandGradient =
        Theme.of(context).extension<BrandGradient>() ?? BrandGradient.brand;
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
          colors: <Color>[brandGradient.start, brandGradient.end],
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

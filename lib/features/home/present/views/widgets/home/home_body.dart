import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:fakhama_alayat/features/home/domain/entities/store_brand.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_category.dart';

import '../catalog/catalog_section.dart';
import '../contact/contact_section.dart';
import '../contact/store_footer.dart';
import '../shop/brands_section.dart';
import '../shop/categories_section.dart';
import 'hero_section.dart';
import 'preview_banner.dart';

// جسم الصفحة الرئيسية: قائمة تمرير واحدة بعرض أقصى متجاوب مع الشاشة.
class HomeBody extends StatelessWidget {
  const HomeBody({
    super.key,
    required this.controller,
    required this.topKey,
    required this.brandsKey,
    required this.catalogKey,
    required this.contactKey,
    required this.onBrowseProducts,
    required this.onBrandTap,
    required this.onCategoryTap,
  });

  final ScrollController controller;
  final GlobalKey topKey;
  final GlobalKey brandsKey;
  final GlobalKey catalogKey;
  final GlobalKey contactKey;
  final VoidCallback onBrowseProducts;
  final ValueChanged<StoreBrand> onBrandTap;
  final ValueChanged<StoreCategory> onCategoryTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double maxWidth = constraints.maxWidth >= 1024
            ? 1100
            : constraints.maxWidth >= 600
            ? 900
            : constraints.maxWidth;
        return Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: ListView(
              // صفحة واحدة قصيرة: بناء كل الأقسام من الأول حتى يعمل التمرير للأقسام البعيدة.
              scrollCacheExtent: const ScrollCacheExtent.pixels(8000),
              controller: controller,
              // مساحة سفلية إضافية حتى لا يغطي الزر العائم آخر أسطر الفوتر.
              padding: EdgeInsetsDirectional.fromSTEB(16.r, 16.r, 16.r, 96.r),
              children: <Widget>[
                const PreviewBanner(),
                SizedBox(height: 12.h),
                KeyedSubtree(
                  key: topKey,
                  child: HeroSection(onBrowseProducts: onBrowseProducts),
                ),
                SizedBox(height: 24.h),
                KeyedSubtree(
                  key: brandsKey,
                  child: BrandsSection(onBrandTap: onBrandTap),
                ),
                SizedBox(height: 24.h),
                CategoriesSection(onCategoryTap: onCategoryTap),
                SizedBox(height: 24.h),
                KeyedSubtree(key: catalogKey, child: const CatalogSection()),
                SizedBox(height: 24.h),
                KeyedSubtree(key: contactKey, child: const ContactSection()),
                SizedBox(height: 24.h),
                const StoreFooter(),
                SizedBox(height: 16.h),
              ],
            ),
          ),
        );
      },
    );
  }
}

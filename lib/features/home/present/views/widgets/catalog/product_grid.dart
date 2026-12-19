import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:fakhama_alayat/features/home/domain/entities/store_product.dart';
import 'package:fakhama_alayat/features/home/present/cubit/catalog_cubit.dart';

import '../cards/product_card.dart';
import '../dialogs/product_details_dialog.dart';

// شبكة منتجات الكتالوج أو حالة عدم وجود نتائج مطابقة.
class ProductGrid extends StatelessWidget {
  const ProductGrid({super.key, required this.products});

  final List<StoreProduct> products;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    if (products.isEmpty) {
      return Card(
        child: Padding(
          padding: .all(20.r),
          child: Column(
            crossAxisAlignment: .start,
            children: <Widget>[
              Text(
                'لا توجد منتجات مطابقة للفلاتر الحالية. جرّب مسح الفلاتر أو تغيير كلمة البحث.',
                style: textTheme.bodyLarge,
              ),
              SizedBox(height: 8.h),
              TextButton.icon(
                onPressed: context.read<CatalogCubit>().clearFilters,
                icon: const FaIcon(FontAwesomeIcons.xmark),
                label: const Text('عرض كل المنتجات'),
              ),
            ],
          ),
        ),
      );
    }
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: products.length,
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 280.w,
        // ارتفاع البطاقة يتسع بتكبير خط النظام حتى لا تُقص النصوص.
        mainAxisExtent: 448.h * MediaQuery.textScalerOf(context).scale(1),
        crossAxisSpacing: 12.w,
        mainAxisSpacing: 12.h,
      ),
      itemBuilder: (BuildContext context, int index) {
        final StoreProduct product = products[index];
        return ProductCard(
          product: product,
          onDetails: () {
            showProductDetails(context, product);
          },
        );
      },
    );
  }
}

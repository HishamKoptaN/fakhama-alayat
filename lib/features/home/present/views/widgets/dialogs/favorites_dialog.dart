import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:fakhama_alayat/features/home/data/catalog_data.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_brand.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_category.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_product.dart';
import 'package:fakhama_alayat/features/home/present/cubit/cart_cubit.dart';
import 'package:fakhama_alayat/features/home/present/cubit/favorites_cubit.dart';

import 'product_details_dialog.dart';

// فتح نافذة المفضلة من أي مكان داخل التطبيق.
void showFavoritesDialog(BuildContext context) {
  showDialog<void>(
    context: context,
    builder: (BuildContext dialogContext) {
      // النافذة مسار جديد خارج شجرة الصفحة، فنمرر الكيوبتات صراحة.
      return MultiBlocProvider(
        providers: <BlocProvider<dynamic>>[
          BlocProvider<FavoritesCubit>.value(
            value: context.read<FavoritesCubit>(),
          ),
          BlocProvider<CartCubit>.value(value: context.read<CartCubit>()),
        ],
        child: const FavoritesDialog(),
      );
    },
  );
}

// عرض المنتجات المحفوظة مع إمكانية إزالتها.
class FavoritesDialog extends StatelessWidget {
  const FavoritesDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesCubit, Set<String>>(
      builder: (BuildContext context, Set<String> favorites) {
        final List<StoreProduct> saved = catalogProducts
            .where((StoreProduct product) => favorites.contains(product.id))
            .toList();
        return AlertDialog(
          title: const Text('المفضلة'),
          content: SizedBox(
            width: 360,
            child: saved.isEmpty
                ? const Text(
                    'لا توجد منتجات محفوظة بعد. اضغط القلب على أي منتج لحفظه هنا.',
                  )
                : ListView(
                    shrinkWrap: true,
                    children: <Widget>[
                      for (final StoreProduct product in saved)
                        ListTile(
                          contentPadding: .zero,
                          leading: const FaIcon(FontAwesomeIcons.solidHeart),
                          title: Text(product.name),
                          subtitle: Text(
                            '${product.brand.arabicLabel} • ${product.category.arabicLabel}',
                          ),
                          onTap: () {
                            showProductDetails(context, product);
                          },
                          trailing: IconButton(
                            tooltip: 'إزالة من المفضلة',
                            onPressed: () {
                              context.read<FavoritesCubit>().toggle(product.id);
                            },
                            icon: const FaIcon(FontAwesomeIcons.xmark),
                          ),
                        ),
                    ],
                  ),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('إغلاق'),
            ),
          ],
        );
      },
    );
  }
}

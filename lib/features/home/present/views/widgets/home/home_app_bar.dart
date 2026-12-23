import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:fakhama_alayat/config/store_config.dart';
import 'package:fakhama_alayat/core/utils/contact_actions.dart';
import 'package:fakhama_alayat/features/home/present/cubit/cart_cubit.dart';
import 'package:fakhama_alayat/features/home/present/cubit/favorites_cubit.dart';

import '../dialogs/cart_launcher.dart';
import '../dialogs/favorites_dialog.dart';
import 'theme_mode_button.dart';

// الشريط العلوي: اسم المحل وروابط أقسام الصفحة وزر فيسبوك.
class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({
    super.key,
    required this.isWide,
    required this.onHomeTap,
    required this.onBrandsTap,
    required this.onCatalogTap,
    required this.onContactTap,
  });

  final bool isWide;
  final VoidCallback onHomeTap;
  final VoidCallback onBrandsTap;
  final VoidCallback onCatalogTap;
  final VoidCallback onContactTap;

  @override
  Size get preferredSize {
    return const Size.fromHeight(kToolbarHeight);
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        StoreConfig.storeName,
        style: Theme.of(context).textTheme.titleLarge,
      ),
      actions: <Widget>[
        const ThemeModeButton(),
        if (isWide) ...<Widget>[
          TextButton(onPressed: onHomeTap, child: const Text('الرئيسية')),
          TextButton(onPressed: onBrandsTap, child: const Text('الماركات')),
          TextButton(onPressed: onCatalogTap, child: const Text('الكتالوج')),
          TextButton(onPressed: onContactTap, child: const Text('تواصل معنا')),
        ],
        IconButton(
          tooltip: 'السلة',
          onPressed: () {
            showCartDialog(context);
          },
          icon: BlocBuilder<CartCubit, Map<String, int>>(
            builder: (BuildContext context, Map<String, int> items) {
              int count = 0;
              for (final int quantity in items.values) {
                count += quantity;
              }
              return Badge(
                isLabelVisible: count > 0,
                label: Text('$count'),
                child: const FaIcon(FontAwesomeIcons.cartShopping),
              );
            },
          ),
        ),
        IconButton(
          tooltip: 'المفضلة',
          onPressed: () {
            showFavoritesDialog(context);
          },
          icon: BlocBuilder<FavoritesCubit, Set<String>>(
            builder: (BuildContext context, Set<String> favorites) {
              return Badge(
                isLabelVisible: favorites.isNotEmpty,
                label: Text('${favorites.length}'),
                child: const FaIcon(FontAwesomeIcons.heart),
              );
            },
          ),
        ),
        IconButton(
          tooltip: 'فيسبوك',
          onPressed: () {
            openFacebook();
          },
          icon: const FaIcon(FontAwesomeIcons.facebook),
        ),
      ],
    );
  }
}

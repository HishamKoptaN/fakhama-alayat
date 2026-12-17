import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:fakhama_alayat/features/home/present/cubit/favorites_cubit.dart';

// زر قلب لحفظ منتج في المفضلة أو إزالته.
class FavoriteButton extends StatelessWidget {
  const FavoriteButton({super.key, required this.productId});

  final String productId;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return BlocBuilder<FavoritesCubit, Set<String>>(
      builder: (BuildContext context, Set<String> favorites) {
        final bool saved = favorites.contains(productId);
        return IconButton(
          tooltip: saved ? 'إزالة من المفضلة' : 'حفظ في المفضلة',
          visualDensity: .compact,
          onPressed: () {
            context.read<FavoritesCubit>().toggle(productId);
          },
          icon: FaIcon(
            saved ? FontAwesomeIcons.solidHeart : FontAwesomeIcons.heart,
            color: saved ? scheme.secondary : null,
          ),
        );
      },
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:fakhama_alayat/features/home/present/cubit/cart_cubit.dart';

// زر إضافة منتج إلى سلة الطلبات مع تنبيه سريع.
class AddToCartButton extends StatelessWidget {
  const AddToCartButton({super.key, required this.productId});

  final String productId;

  @override
  Widget build(BuildContext context) {
    return FilledButton.tonalIcon(
      onPressed: () {
        context.read<CartCubit>().add(productId);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('أُضيف المنتج إلى السلة')),
        );
      },
      icon: const FaIcon(FontAwesomeIcons.cartPlus),
      label: const Text('أضف للسلة'),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:fakhama_alayat/features/home/present/cubit/cart_cubit.dart';

// زر إضافة منتج إلى سلة الطلبات مع تنبيه سريع، بشكليه الكامل والمضغوط.
class AddToCartButton extends StatelessWidget {
  const AddToCartButton({
    super.key,
    required this.productId,
    this.compact = false,
  });

  final String productId;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    if (compact) {
      return OutlinedButton(
        onPressed: () {
          _add(context);
        },
        child: const FittedBox(fit: .scaleDown, child: Text('أضف')),
      );
    }
    return FilledButton.tonalIcon(
      onPressed: () {
        _add(context);
      },
      icon: const FaIcon(FontAwesomeIcons.cartPlus),
      label: const Text('أضف للسلة'),
    );
  }

  void _add(BuildContext context) {
    context.read<CartCubit>().add(productId);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('أُضيف المنتج إلى السلة')),
    );
  }
}

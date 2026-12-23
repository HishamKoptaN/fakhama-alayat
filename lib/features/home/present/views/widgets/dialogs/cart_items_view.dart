import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:fakhama_alayat/features/home/data/catalog_data.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_product.dart';
import 'package:fakhama_alayat/features/home/present/cubit/cart_cubit.dart';

// قائمة بنود السلة مع الإجمالي التقديري عند توفر الأسعار.
class CartItemsView extends StatelessWidget {
  const CartItemsView({super.key, required this.items});

  final Map<String, int> items;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const Text('السلة فارغة. أضف منتجات من نافذة تفاصيل أي منتج.');
    }
    final num? total = cartTotal(items);
    return Column(
      mainAxisSize: .min,
      crossAxisAlignment: .stretch,
      children: <Widget>[
        for (final MapEntry<String, int> entry in items.entries)
          CartTile(productId: entry.key, quantity: entry.value),
        if (total != null) ...<Widget>[
          const SizedBox(height: 8),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: Text(
              'الإجمالي التقديري: ${total.toStringAsFixed(0)} جنيه',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
        ],
      ],
    );
  }
}

// بند منتج واحد داخل السلة مع التحكم في كميته.
class CartTile extends StatelessWidget {
  const CartTile({
    super.key,
    required this.productId,
    required this.quantity,
  });

  final String productId;
  final int quantity;

  @override
  Widget build(BuildContext context) {
    final StoreProduct? product = productById(productId);
    final CartCubit cubit = context.read<CartCubit>();
    return Padding(
      padding: EdgeInsetsDirectional.only(bottom: 4.h),
      child: Column(
        crossAxisAlignment: .start,
        children: <Widget>[
          Text(
            product?.name ?? productId,
            style: Theme.of(context).textTheme.titleSmall,
          ),
          Row(
            children: <Widget>[
              Expanded(child: Text('الكمية: $quantity')),
              IconButton(
                tooltip: 'تقليل',
                onPressed: () {
                  cubit.decrement(productId);
                },
                icon: const FaIcon(FontAwesomeIcons.minus),
              ),
              IconButton(
                tooltip: 'زيادة',
                onPressed: () {
                  cubit.add(productId);
                },
                icon: const FaIcon(FontAwesomeIcons.plus),
              ),
              IconButton(
                tooltip: 'إزالة',
                onPressed: () {
                  cubit.remove(productId);
                },
                icon: const FaIcon(FontAwesomeIcons.trashCan),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

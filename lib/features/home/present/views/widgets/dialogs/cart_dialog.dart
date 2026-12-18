import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:fakhama_alayat/core/utils/contact_actions.dart';
import 'package:fakhama_alayat/features/home/data/catalog_data.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_product.dart';
import 'package:fakhama_alayat/features/home/present/cubit/cart_cubit.dart';

// فتح نافذة السلة من أي مكان داخل التطبيق.
void showCartDialog(BuildContext context) {
  showDialog<void>(
    context: context,
    builder: (BuildContext dialogContext) {
      // النافذة مسار جديد خارج شجرة الصفحة، فنمرر الكيوبت صراحة.
      return BlocProvider<CartCubit>.value(
        value: context.read<CartCubit>(),
        child: const CartDialog(),
      );
    },
  );
}

// عرض محتوى السلة وتعديل الكميات وإرسال الطلب.
class CartDialog extends StatelessWidget {
  const CartDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartCubit, Map<String, int>>(
      builder: (BuildContext context, Map<String, int> items) {
        return AlertDialog(
          title: const Text('سلة الطلبات'),
          content: SizedBox(
            width: 380,
            child: items.isEmpty
                ? const Text(
                    'السلة فارغة. أضف منتجات من نافذة تفاصيل أي منتج.',
                  )
                : Column(
                    mainAxisSize: .min,
                    children: <Widget>[
                      ListView(
                        shrinkWrap: true,
                        children: <Widget>[
                          for (final MapEntry<String, int> entry
                              in items.entries)
                            _CartTile(
                              productId: entry.key,
                              quantity: entry.value,
                            ),
                        ],
                      ),
                      if (cartTotal(items) != null) ...<Widget>[
                        const SizedBox(height: 8),
                        Align(
                          alignment: AlignmentDirectional.centerEnd,
                          child: Text(
                            'الإجمالي التقديري: ${cartTotal(items)!.toStringAsFixed(0)} جنيه',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                      ],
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
            if (items.isNotEmpty)
              TextButton(
                onPressed: () {
                  context.read<CartCubit>().clear();
                },
                child: const Text('مسح السلة'),
              ),
            FilledButton.icon(
              onPressed: items.isEmpty
                  ? null
                  : () {
                      openWhatsApp(message: cartOrderMessage(items));
                    },
              icon: const FaIcon(FontAwesomeIcons.whatsapp),
              label: const Text('أرسل الطلب'),
            ),
          ],
        );
      },
    );
  }
}

// بند منتج واحد داخل السلة مع التحكم في كميته.
class _CartTile extends StatelessWidget {
  const _CartTile({required this.productId, required this.quantity});

  final String productId;
  final int quantity;

  @override
  Widget build(BuildContext context) {
    final StoreProduct? product = productById(productId);
    final CartCubit cubit = context.read<CartCubit>();
    return ListTile(
      contentPadding: .zero,
      title: Text(product?.name ?? productId),
      subtitle: Text('الكمية: $quantity'),
      trailing: Row(
        mainAxisSize: .min,
        children: <Widget>[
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
    );
  }
}

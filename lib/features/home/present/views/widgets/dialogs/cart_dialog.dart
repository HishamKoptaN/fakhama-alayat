import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:fakhama_alayat/core/utils/contact_actions.dart';
import 'package:fakhama_alayat/features/home/present/cubit/cart_cubit.dart';

import 'cart_items_view.dart';
import 'cart_note_field.dart';
import 'cart_sheet.dart';

// فتح السلة: ورقة سفلية على الموبايل وحوار على الشاشات الواسعة.
void showCartDialog(BuildContext context) {
  final CartCubit cubit = context.read<CartCubit>();
  if (MediaQuery.sizeOf(context).width < 600) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext sheetContext) {
        return BlocProvider<CartCubit>.value(
          value: cubit,
          child: const CartSheet(),
        );
      },
    );
    return;
  }
  showDialog<void>(
    context: context,
    builder: (BuildContext dialogContext) {
      // النافذة مسار جديد خارج شجرة الصفحة، فنمرر الكيوبت صراحة.
      return BlocProvider<CartCubit>.value(
        value: cubit,
        child: const CartDialog(),
      );
    },
  );
}

// حوار السلة على الشاشات الواسعة.
class CartDialog extends StatefulWidget {
  const CartDialog({super.key});

  @override
  State<CartDialog> createState() {
    return _CartDialogState();
  }
}

class _CartDialogState extends State<CartDialog> {
  String _note = '';

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartCubit, Map<String, int>>(
      builder: (BuildContext context, Map<String, int> items) {
        return AlertDialog(
          title: const Text('سلة الطلبات'),
          content: SizedBox(
            width: 380,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: .min,
                crossAxisAlignment: .stretch,
                children: <Widget>[
                  CartItemsView(items: items),
                  SizedBox(height: 8.h),
                  CartNoteField(
                    onChanged: (String value) {
                      _note = value;
                    },
                  ),
                ],
              ),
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
                      openWhatsApp(
                        message: cartOrderMessage(items, note: _note),
                      );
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

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:fakhama_alayat/features/home/present/cubit/cart_cubit.dart';

import 'cart_actions_bar.dart';
import 'cart_items_view.dart';
import 'cart_note_field.dart';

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
                  SizedBox(height: 8.h),
                  CartActionsBar(items: items, note: _note),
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
          ],
        );
      },
    );
  }
}

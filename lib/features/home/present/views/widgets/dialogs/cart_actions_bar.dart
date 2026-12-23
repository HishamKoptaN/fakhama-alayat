import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:fakhama_alayat/core/utils/contact_actions.dart';
import 'package:fakhama_alayat/features/home/present/cubit/cart_cubit.dart';

// نسخ نص الطلب إلى الحافظة مع تنبيه.
Future<void> copyOrderMessage(
  BuildContext context,
  Map<String, int> items,
  String note,
) async {
  await Clipboard.setData(
    ClipboardData(text: cartOrderMessage(items, note: note)),
  );
  if (!context.mounted) {
    return;
  }
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text('تم نسخ الطلب')),
  );
}

// أزرار السلة المشتركة: مسح ونسخ وإرسال الطلب.
class CartActionsBar extends StatelessWidget {
  const CartActionsBar({super.key, required this.items, required this.note});

  final Map<String, int> items;
  final String note;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: .spaceBetween,
      crossAxisAlignment: .center,
      spacing: 8.w,
      runSpacing: 8.h,
      children: <Widget>[
        if (items.isNotEmpty)
          TextButton(
            onPressed: () {
              context.read<CartCubit>().clear();
            },
            child: const Text('مسح السلة'),
          ),
        if (items.isNotEmpty)
          TextButton.icon(
            onPressed: () {
              copyOrderMessage(context, items, note);
            },
            icon: const FaIcon(FontAwesomeIcons.copy, size: 14),
            label: const Text('نسخ'),
          ),
        FilledButton.icon(
          onPressed: items.isEmpty
              ? null
              : () {
                  openWhatsApp(message: cartOrderMessage(items, note: note));
                },
          icon: const FaIcon(FontAwesomeIcons.whatsapp),
          label: const Text('أرسل الطلب'),
        ),
      ],
    );
  }
}

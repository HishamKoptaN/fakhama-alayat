import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:fakhama_alayat/features/home/present/cubit/cart_cubit.dart';

import 'cart_dialog.dart';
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

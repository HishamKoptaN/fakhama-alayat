import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:fakhama_alayat/core/utils/contact_actions.dart';
import 'package:fakhama_alayat/features/home/present/cubit/cart_cubit.dart';

import 'cart_items_view.dart';
import 'cart_note_field.dart';

// ورقة السلة السفلية على الموبايل.
class CartSheet extends StatefulWidget {
  const CartSheet({super.key});

  @override
  State<CartSheet> createState() {
    return _CartSheetState();
  }
}

class _CartSheetState extends State<CartSheet> {
  String _note = '';

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return BlocBuilder<CartCubit, Map<String, int>>(
      builder: (BuildContext context, Map<String, int> items) {
        return Padding(
          padding: EdgeInsetsDirectional.only(
            start: 16.r,
            end: 16.r,
            top: 12.h,
            bottom: MediaQuery.viewInsetsOf(context).bottom + 16.h,
          ),
          child: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .stretch,
            children: <Widget>[
              Center(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: scheme.outlineVariant,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                'سلة الطلبات',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              SizedBox(height: 8.h),
              Flexible(
                child: SingleChildScrollView(child: CartItemsView(items: items)),
              ),
              SizedBox(height: 8.h),
              CartNoteField(
                onChanged: (String value) {
                  _note = value;
                },
              ),
              SizedBox(height: 12.h),
              Wrap(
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
              ),
            ],
          ),
        );
      },
    );
  }
}

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:fakhama_alayat/features/home/present/cubit/catalog_cubit.dart';

// حقل بحث الكتالوج: يرسل كل تغيير نصي للكيوبت، ويعكس الحالة عند مسحها.
class CatalogSearchField extends StatefulWidget {
  const CatalogSearchField({super.key, required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  State<CatalogSearchField> createState() {
    return _CatalogSearchFieldState();
  }
}

class _CatalogSearchFieldState extends State<CatalogSearchField> {
  late final CatalogCubit _cubit;
  late final TextEditingController _controller;
  late final StreamSubscription<CatalogState> _subscription;

  @override
  void initState() {
    super.initState();
    _cubit = context.read<CatalogCubit>();
    _controller = TextEditingController(text: _cubit.state.query);
    _subscription = _cubit.stream.listen(_syncFromState);
  }

  // يعكس التغييرات الخارجية (مسح الفلاتر) دون مقاطعة الكتابة العادية.
  void _syncFromState(CatalogState state) {
    if (state.query != _controller.text.trim()) {
      _controller.text = state.query;
    }
  }

  @override
  void dispose() {
    _subscription.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return TextField(
      controller: _controller,
      onChanged: widget.onChanged,
      decoration: InputDecoration(
        labelText: 'ابحث عن منتج أو ماركة أو قسم...',
        prefixIcon: FaIcon(
          FontAwesomeIcons.magnifyingGlass,
          color: scheme.primary,
        ),
        filled: true,
        fillColor: scheme.surface,
        border: OutlineInputBorder(borderRadius: .circular(14.r)),
      ),
    );
  }
}

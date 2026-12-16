import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

// حقل بحث الكتالوج: يرسل كل تغيير نصي للكيوبت مباشرة.
class CatalogSearchField extends StatelessWidget {
  const CatalogSearchField({super.key, required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return TextField(
      onChanged: onChanged,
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

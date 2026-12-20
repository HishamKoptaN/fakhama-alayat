import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// حقل ملاحظة اختيارية تُرفق برسالة الطلب.
class CartNoteField extends StatelessWidget {
  const CartNoteField({super.key, required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      textInputAction: .done,
      decoration: InputDecoration(
        labelText: 'ملاحظة على الطلب (اختياري)',
        filled: true,
        fillColor: Theme.of(context).colorScheme.surface,
        border: OutlineInputBorder(borderRadius: .circular(14.r)),
      ),
    );
  }
}

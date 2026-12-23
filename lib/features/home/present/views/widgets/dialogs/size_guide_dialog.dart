import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

// فتح نافذة دليل المقاسات من أي مكان.
void showSizeGuideDialog(BuildContext context) {
  showDialog<void>(
    context: context,
    builder: (BuildContext context) {
      return const SizeGuideDialog();
    },
  );
}

// زر فتح دليل المقاسات.
class SizeGuideButton extends StatelessWidget {
  const SizeGuideButton({super.key});

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: () {
        showSizeGuideDialog(context);
      },
      icon: const FaIcon(FontAwesomeIcons.ruler, size: 14),
      label: const Text('دليل المقاسات'),
    );
  }
}

// إرشادات عامة للقياس قبل الاستفسار من المحل.
class SizeGuideDialog extends StatelessWidget {
  const SizeGuideDialog({super.key});

  static const List<String> _tips = <String>[
    'قِس الصدر تحت الإبط مع إبقاء الشريط أفقياً ومستقيماً.',
    'قِس الخصر عند أضيق نقطة فوق السرة.',
    'قِس الطول من أعلى الكتف حتى الطرف.',
    'قارن قياساتك بالمقاسات المتاحة داخل كل منتج؛ فقد تختلف بين الماركات.',
    'عند التردد بين مقاسين اختر الأكبر للراحة، أو استفسر من المحل.',
  ];

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    return AlertDialog(
      title: const Text('دليل المقاسات'),
      content: SizedBox(
        width: 360,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .start,
            children: <Widget>[
              for (final String tip in _tips) ...<Widget>[
                Row(
                  crossAxisAlignment: .start,
                  children: <Widget>[
                    const FaIcon(FontAwesomeIcons.ruler, size: 14),
                    SizedBox(width: 8.w),
                    Expanded(child: Text(tip, style: textTheme.bodyMedium)),
                  ],
                ),
                SizedBox(height: 8.h),
              ],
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
  }
}

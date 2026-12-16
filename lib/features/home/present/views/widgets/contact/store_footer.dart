import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:fakhama_alayat/config/store_config.dart';
import 'package:fakhama_alayat/core/utils/contact_actions.dart';

// تذييل الصفحة: اسم المحل والماركات ورابط فيسبوك.
class StoreFooter extends StatelessWidget {
  const StoreFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final int year = DateTime.now().year;
    return Column(
      children: <Widget>[
        Divider(color: scheme.primary),
        SizedBox(height: 12.h),
        Text(
          '${StoreConfig.storeName} — ${StoreConfig.tagline}',
          textAlign: .center,
          style: textTheme.titleMedium?.copyWith(color: scheme.primary),
        ),
        SizedBox(height: 6.h),
        Text(
          '© $year ${StoreConfig.address}',
          textAlign: .center,
          style: textTheme.bodySmall,
        ),
        SizedBox(height: 10.h),
        TextButton(
          onPressed: () {
            openFacebook();
          },
          child: const Text('صفحتنا على فيسبوك'),
        ),
      ],
    );
  }
}

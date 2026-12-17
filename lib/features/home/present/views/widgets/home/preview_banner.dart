import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:fakhama_alayat/config/store_config.dart';

// شريط تنبيه يظهر ما دامت بيانات المحل المعروضة مؤقتة للمعاينة.
class PreviewBanner extends StatelessWidget {
  const PreviewBanner({super.key});

  @override
  Widget build(BuildContext context) {
    if (!StoreConfig.isPreviewData) {
      return const SizedBox.shrink();
    }
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Container(
      padding: .symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: scheme.secondaryContainer,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: <Widget>[
          FaIcon(
            FontAwesomeIcons.circleInfo,
            color: scheme.onSecondaryContainer,
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: Text(
              'نسخة معاينة: أرقام التواصل مؤقتة وتُستكمل من المحل.',
              style: TextStyle(color: scheme.onSecondaryContainer),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:fakhama_alayat/config/store_config.dart';
import 'package:fakhama_alayat/core/utils/contact_actions.dart';

import 'delivery_payment_tile.dart';

// قسم التواصل والعنوان والمواعيد، مع إخفاء أي بيانات غير مكتملة بعد.
class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: .all(16.r),
        child: Column(
          crossAxisAlignment: .start,
          children: <Widget>[
            Text('تواصل معنا', style: textTheme.headlineSmall),
            SizedBox(height: 12.h),
            ListTile(
              contentPadding: .zero,
              leading: const FaIcon(FontAwesomeIcons.locationDot),
              title: Text(StoreConfig.address, style: textTheme.titleMedium),
              subtitle: Text(
                StoreConfig.hasAddressDetails
                    ? StoreConfig.addressDetails
                    : 'العنوان التفصيلي يُستكمل من المحل.',
              ),
            ),
            ListTile(
              contentPadding: .zero,
              leading: const FaIcon(FontAwesomeIcons.clock),
              title: Text('مواعيد العمل', style: textTheme.titleMedium),
              subtitle: Text(
                StoreConfig.hasWorkingHours
                    ? StoreConfig.workingHours
                    : 'مواعيد العمل تُستكمل من المحل وتُنشر على فيسبوك.',
              ),
            ),
            const DeliveryPaymentTile(),
            if (StoreConfig.hasPhone)
              ListTile(
                contentPadding: .zero,
                leading: const FaIcon(FontAwesomeIcons.phone),
                title: Text(
                  StoreConfig.phoneNumber,
                  style: textTheme.titleMedium,
                ),
                subtitle: const Text('اتصل بينا في مواعيد العمل'),
              ),
            SizedBox(height: 12.h),
            Wrap(
              spacing: 12.w,
              runSpacing: 12.h,
              children: <Widget>[
                FilledButton.icon(
                  onPressed: () {
                    openWhatsApp();
                  },
                  icon: FaIcon(
                    StoreConfig.hasWhatsApp
                        ? FontAwesomeIcons.whatsapp
                        : FontAwesomeIcons.facebook,
                  ),
                  label: Text(
                    StoreConfig.hasWhatsApp
                        ? 'كلمنا واتساب'
                        : 'تابعنا على فيسبوك',
                  ),
                ),
                if (StoreConfig.hasPhone)
                  FilledButton.tonal(
                    onPressed: () {
                      openPhone();
                    },
                    child: const Text('اتصال'),
                  ),
                if (!StoreConfig.hasWhatsApp)
                  Chip(label: Text('رقم الواتساب يُضاف من المحل قريباً')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:fakhama_alayat/config/store_config.dart';
import 'package:fakhama_alayat/core/utils/contact_actions.dart';

// زر تواصل عائم يفتح واتساب أو فيسبوك من أي موضع في الصفحة.
class ContactFab extends StatelessWidget {
  const ContactFab({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      tooltip: StoreConfig.hasWhatsApp ? 'تواصل واتساب' : 'صفحة فيسبوك',
      onPressed: () {
        openWhatsApp();
      },
      child: FaIcon(
        StoreConfig.hasWhatsApp
            ? FontAwesomeIcons.whatsapp
            : FontAwesomeIcons.facebook,
      ),
    );
  }
}

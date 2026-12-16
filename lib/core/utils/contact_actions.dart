import 'package:url_launcher/url_launcher.dart';

import 'package:fakhama_alayat/config/store_config.dart';

// فتح رابط خارجي في المتصفح أو التطبيق المناسب.
Future<void> openExternalUrl(String url) async {
  await launchUrl(Uri.parse(url), mode: .externalApplication);
}

// فتح صفحة فيسبوك الرسمية للمحل.
void openFacebook() {
  openExternalUrl(StoreConfig.facebookUrl);
}

// فتح الواتساب على رقم المحل، مع رسالة جاهزة اختيارية.
void openWhatsApp({String? message}) {
  final String number = StoreConfig.whatsappNumber;
  if (number.isEmpty) {
    openFacebook();
    return;
  }
  String url = 'https://wa.me/$number';
  if (message != null && message.isNotEmpty) {
    url = '$url?text=${Uri.encodeComponent(message)}';
  }
  openExternalUrl(url);
}

// فتح طلب الاتصال برقم المحل عند توفره.
void openPhone() {
  final String number = StoreConfig.phoneNumber;
  if (number.isEmpty) {
    openFacebook();
    return;
  }
  openExternalUrl('tel:$number');
}

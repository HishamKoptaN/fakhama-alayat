import 'package:url_launcher/url_launcher.dart';

import 'package:fakhama_alayat/config/store_config.dart';

// فتح رابط خارجي في المتصفح أو التطبيق المناسب، مع تقرير نجاح الإطلاق.
Future<bool> openExternalUrl(String url) async {
  try {
    return await launchUrl(Uri.parse(url), mode: .externalApplication);
  } catch (_) {
    return false;
  }
}

// فتح صفحة فيسبوك الرسمية للمحل.
Future<void> openFacebook() async {
  await openExternalUrl(StoreConfig.facebookUrl);
}

// فتح الواتساب على رقم المحل، مع رسالة جاهزة اختيارية.
Future<void> openWhatsApp({String? message}) async {
  if (!StoreConfig.hasWhatsApp) {
    await openFacebook();
    return;
  }
  final String number = StoreConfig.whatsappNumber;
  String url = 'https://wa.me/$number';
  if (message != null && message.isNotEmpty) {
    url = '$url?text=${Uri.encodeComponent(message)}';
  }
  final bool opened = await openExternalUrl(url);
  if (!opened) {
    await openFacebook();
  }
}

// فتح طلب الاتصال برقم المحل عند توفره.
Future<void> openPhone() async {
  if (!StoreConfig.hasPhone) {
    await openFacebook();
    return;
  }
  final bool opened = await openExternalUrl('tel:${StoreConfig.phoneNumber}');
  if (!opened) {
    await openFacebook();
  }
}

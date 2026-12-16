import 'package:flutter_test/flutter_test.dart';
import 'package:fakhama_alayat/config/store_config.dart';

void main() {
  test('أرقام المعاينة المؤقتة تُعامل كغير متاحة', () {
    expect(StoreConfig.hasWhatsApp, isFalse);
    expect(StoreConfig.hasPhone, isFalse);
  });
}

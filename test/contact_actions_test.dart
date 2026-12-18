import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fakhama_alayat/core/utils/contact_actions.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('فشل فتح الرابط يرجع false بدل استثناء', () async {
    const MethodChannel channel = MethodChannel(
      'plugins.flutter.io/url_launcher',
    );
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall call) async {
          throw PlatformException(code: 'ACTIVITY_NOT_FOUND');
        });
    addTearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null);
    });

    final bool opened = await openExternalUrl('https://example.com');

    expect(opened, isFalse);
  });
}

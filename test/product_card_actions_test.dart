import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fakhama_alayat/main.dart';

void main() {
  testWidgets('زر الاستفسار في بطاقة المنتج يفتح رابطاً خارجياً', (
    WidgetTester tester,
  ) async {
    const MethodChannel channel = MethodChannel(
      'plugins.flutter.io/url_launcher',
    );
    final List<MethodCall> calls = <MethodCall>[];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall call) async {
          calls.add(call);
          return true;
        });
    addTearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null);
    });

    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const FakhamaAlayatApp());
    await tester.pump();

    await tester.scrollUntilVisible(
      find.text('الكتالوج'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('استفسر').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('استفسر').first);
    await tester.pumpAndSettle();

    expect(calls, isNotEmpty);
    expect(
      calls.first.arguments.toString(),
      anyOf(contains('wa.me'), contains('facebook.com')),
    );
  });
}

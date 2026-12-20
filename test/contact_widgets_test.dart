import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'test_helpers.dart';

void main() {
  testWidgets('زر التواصل يفتح رابطًا خارجيًا عبر url_launcher', (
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

    await pumpHome(tester);

    await tester.scrollUntilVisible(
      find.text('تواصل معنا'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    final Finder button = find.text('كلمنا واتساب').evaluate().isNotEmpty
        ? find.text('كلمنا واتساب')
        : find.text('تابعنا على فيسبوك');
    await tester.tap(button);
    await tester.pumpAndSettle();

    expect(calls, isNotEmpty);
    expect(calls.first.arguments.toString(), contains('facebook.com'));
  });

  testWidgets('الزر العائم يفتح رابط التواصل', (WidgetTester tester) async {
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

    await pumpHome(tester);

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    expect(calls, isNotEmpty);
    expect(
      calls.first.arguments.toString(),
      anyOf(contains('wa.me'), contains('facebook.com')),
    );
  });
}

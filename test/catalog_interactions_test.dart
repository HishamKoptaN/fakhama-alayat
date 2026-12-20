import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fakhama_alayat/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

// إعداد حجم الشاشة وضخ الصفحة الرئيسية لكل اختبار تفاعلي.
Future<void> pumpHome(WidgetTester tester) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(() {
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
  await tester.pumpWidget(const FakhamaAlayatApp());
  await tester.pump();
}

void main() {
  testWidgets('فتح تفاصيل منتج من الكتالوج ثم إغلاق الحوار', (
    WidgetTester tester,
  ) async {
    await pumpHome(tester);

    await tester.tap(find.text('تصفح الكتالوج'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('بوكسر قطن رجالي'));
    await tester.pumpAndSettle();

    expect(find.text('استفسر الآن'), findsOneWidget);
    expect(find.text('إغلاق'), findsOneWidget);

    await tester.tap(find.text('إغلاق'));
    await tester.pumpAndSettle();

    expect(find.text('إغلاق'), findsNothing);
  });

  testWidgets('البحث في الكتالوج ثم مسح الفلاتر يعيد كل المنتجات', (
    WidgetTester tester,
  ) async {
    await pumpHome(tester);

    await tester.tap(find.text('تصفح الكتالوج'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'دايس');
    await tester.pumpAndSettle();

    expect(find.text('بوكسر قطن رجالي'), findsNothing);
    expect(find.text('بوكسر دايس رجالي'), findsOneWidget);
    expect(find.text('مسح كل الفلاتر'), findsOneWidget);

    await tester.tap(find.text('مسح كل الفلاتر'));
    await tester.pumpAndSettle();

    expect(find.text('بوكسر قطن رجالي'), findsOneWidget);
  });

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

  testWidgets('زر نسخ الرابط ينسخ رابط الفلاتر الحالي', (
    WidgetTester tester,
  ) async {
    String? copied;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (
          MethodCall call,
        ) async {
          if (call.method == 'Clipboard.setData') {
            copied =
                (call.arguments as Map<Object?, Object?>)['text'] as String?;
          }
          return null;
        });
    addTearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, null);
    });

    await pumpHome(tester);
    await tester.scrollUntilVisible(
      find.byTooltip('نسخ رابط الفلاتر'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('نسخ رابط الفلاتر'));
    await tester.pumpAndSettle();

    expect(copied, isNotNull);
    expect(copied, contains('fakhama'));
    expect(find.text('تم نسخ رابط الفلاتر'), findsOneWidget);
  });

  testWidgets('حفظ منتج في المفضلة يظهر في النافذة ويمكن إزالته', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await pumpHome(tester);

    await tester.scrollUntilVisible(
      find.text('الكتالوج'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byTooltip('حفظ في المفضلة').first);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('حفظ في المفضلة').first);
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('المفضلة'));
    await tester.pumpAndSettle();

    final Finder dialog = find.byType(AlertDialog);
    expect(dialog, findsOneWidget);
    expect(
      find.descendant(of: dialog, matching: find.text('بوكسر قطن رجالي')),
      findsOneWidget,
    );

    await tester.tap(
      find.descendant(of: dialog, matching: find.byTooltip('إزالة من المفضلة')),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('لا توجد منتجات محفوظة'), findsOneWidget);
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

  testWidgets('إضافة منتج للسلة تظهر في نافذة السلة', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await pumpHome(tester);

    await tester.scrollUntilVisible(
      find.text('الكتالوج'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('التفاصيل').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('التفاصيل').first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('أضف للسلة'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('إغلاق'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('السلة'));
    await tester.pumpAndSettle();

    expect(find.text('سلة الطلبات'), findsOneWidget);
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.text('بوكسر قطن رجالي'), findsWidgets);
  });

  testWidgets('زر عرض كل المنتجات يعيد الكتالوج بعد بحث بلا نتائج', (
    WidgetTester tester,
  ) async {
    await pumpHome(tester);

    await tester.scrollUntilVisible(
      find.text('الكتالوج'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'كلمة غير موجودة');
    await tester.pumpAndSettle();

    expect(find.text('عرض كل المنتجات'), findsOneWidget);

    await tester.tap(find.text('عرض كل المنتجات'));
    await tester.pumpAndSettle();

    expect(find.text('بوكسر قطن رجالي'), findsOneWidget);
  });

  testWidgets('الضغط على منتج في المفضلة يفتح تفاصيله', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await pumpHome(tester);

    await tester.scrollUntilVisible(
      find.text('الكتالوج'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byTooltip('حفظ في المفضلة').first);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('حفظ في المفضلة').first);
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('المفضلة'));
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.text('بوكسر قطن رجالي'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('استفسر الآن'), findsOneWidget);
  });

  testWidgets('إرسال الطلب يفتح رابطاً خارجياً بعد كتابة ملاحظة', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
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
      find.text('الكتالوج'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('التفاصيل').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('التفاصيل').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('أضف للسلة'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('إغلاق'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('السلة'));
    await tester.pumpAndSettle();

    final Finder noteField = find.descendant(
      of: find.byType(BottomSheet),
      matching: find.byType(TextField),
    );
    expect(noteField, findsOneWidget);
    await tester.enterText(noteField, 'مصر');
    await tester.pumpAndSettle();

    await tester.tap(find.text('أرسل الطلب'));
    await tester.pumpAndSettle();

    expect(calls, isNotEmpty);
  });

  testWidgets('السلة تظهر كحوار على الشاشة الواسعة', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    tester.view.physicalSize = const Size(800, 600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      const FakhamaAlayatApp(designSize: Size(800, 600)),
    );
    await tester.pump();

    await tester.scrollUntilVisible(
      find.text('بوكسر قطن رجالي'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('التفاصيل').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('التفاصيل').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('أضف للسلة'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('إغلاق'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('السلة'));
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.byType(BottomSheet), findsNothing);
  });

  testWidgets('مسح السلة يفرغها من النافذة', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await pumpHome(tester);

    await tester.scrollUntilVisible(
      find.text('الكتالوج'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('التفاصيل').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('التفاصيل').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('أضف للسلة'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('إغلاق'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('السلة'));
    await tester.pumpAndSettle();

    expect(find.text('مسح السلة'), findsOneWidget);
    await tester.tap(find.text('مسح السلة'));
    await tester.pumpAndSettle();

    expect(find.textContaining('السلة فارغة'), findsOneWidget);
  });
}

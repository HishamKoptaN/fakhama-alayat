import 'package:material_ui/material_ui.dart';

// مفاتيح أقسام الصفحة الرئيسية والتمرير إليها.
class HomeSections {
  final GlobalKey top = GlobalKey();
  final GlobalKey brands = GlobalKey();
  final GlobalKey catalog = GlobalKey();
  final GlobalKey contact = GlobalKey();

  // تمرير ناعم إلى قسم محدد إن كان موجوداً في الشجرة.
  void scrollTo(GlobalKey key) {
    final BuildContext? targetContext = key.currentContext;
    if (targetContext == null) {
      return;
    }
    Scrollable.ensureVisible(
      targetContext,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeInOut,
    );
  }
}

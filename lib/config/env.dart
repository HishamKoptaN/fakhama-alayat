// واجهة بيئة المشروع.
abstract class Env {
  String get webUrl;
  String get apiBaseUrl;
  bool get isProduction;
}

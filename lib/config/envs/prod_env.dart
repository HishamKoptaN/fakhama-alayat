// بيئة الإنتاج: نطاق الويب على مشروع الإنتاج في Firebase Hosting.
import '../env.dart';

class ProdEnv implements Env {
  @override
  String get webUrl => 'https://fakhama-alayat.web.app';

  @override
  String get apiBaseUrl => '';

  @override
  bool get isProduction => true;
}

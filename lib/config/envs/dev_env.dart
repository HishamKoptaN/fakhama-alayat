// بيئة التطوير: نطاق الويب على البيئة التطويرية في Firebase Hosting.
import '../env.dart';

class DevEnv implements Env {
  @override
  String get webUrl => 'https://fakhama-alayat-dev.web.app';

  @override
  String get apiBaseUrl => '';

  @override
  bool get isProduction => false;
}

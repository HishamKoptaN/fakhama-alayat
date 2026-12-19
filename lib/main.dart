import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'config/app_theme.dart';
import 'config/store_config.dart';
import 'features/home/data/catalog_data.dart';
import 'features/home/present/cubit/theme_mode_cubit.dart';
import 'features/home/present/views/home_view.dart';
import 'features/home/present/views/widgets/home/catalog_scope.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await loadCatalog();
  final view = WidgetsBinding.instance.platformDispatcher.views.first;
  final Size logicalSize = view.physicalSize / view.devicePixelRatio;
  runApp(FakhamaAlayatApp(designSize: designSizeFor(logicalSize)));
}

// مقاس تصميم ScreenUtil حسب عرض الشاشة حتى لا تتضخم الخطوط على الشاشات الواسعة.
Size designSizeFor(Size logicalSize) {
  if (logicalSize.width >= 1024) {
    return const Size(1280, 800);
  }
  if (logicalSize.width >= 600) {
    return const Size(800, 600);
  }
  return const Size(390, 844);
}

class FakhamaAlayatApp extends StatelessWidget {
  const FakhamaAlayatApp({
    super.key,
    this.designSize = const Size(390, 844),
    this.initialUri,
  });

  final Size designSize;

  // رابط ابتدائي اختياري للاختبارات؛ الافتراضي هو رابط الصفحة الحالي.
  final Uri? initialUri;

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: designSize,
      minTextAdapt: true,
      builder: (BuildContext context, Widget? child) {
        return CatalogScope(
          initialUri: initialUri ?? Uri.base,
          child: BlocBuilder<ThemeModeCubit, ThemeMode>(
            builder: (BuildContext context, ThemeMode mode) {
              return MaterialApp(
                debugShowCheckedModeBanner: false,
                title: StoreConfig.storeName,
                theme: buildAppTheme(),
                darkTheme: buildAppDarkTheme(),
                themeMode: mode,
                locale: const Locale('ar'),
                supportedLocales: const <Locale>[Locale('ar'), Locale('en')],
                localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
                  ...GlobalMaterialLocalizations.delegates,
                ],
                home: HomeView(initialUri: initialUri),
              );
            },
          ),
        );
      },
    );
  }
}

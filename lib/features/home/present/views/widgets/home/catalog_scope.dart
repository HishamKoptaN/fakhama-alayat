import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';

import 'package:fakhama_alayat/features/home/present/cubit/catalog_cubit.dart';
import 'package:fakhama_alayat/features/home/present/cubit/catalog_query.dart';
import 'package:fakhama_alayat/features/home/present/cubit/cart_cubit.dart';
import 'package:fakhama_alayat/features/home/present/cubit/favorites_cubit.dart';
import 'package:fakhama_alayat/features/home/present/cubit/theme_mode_cubit.dart';

// يوفّر كيوبت الكتالوج والمفضلة ويزامن حالة الكتالوج مع رابط الصفحة على الويب.
class CatalogScope extends StatelessWidget {
  const CatalogScope({
    super.key,
    required this.initialUri,
    required this.child,
  });

  final Uri initialUri;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: <BlocProvider<dynamic>>[
        BlocProvider<CatalogCubit>(
          create: (BuildContext context) {
            final CatalogCubit cubit = CatalogCubit(
              CatalogQuery.read(initialUri),
            );
            if (kIsWeb) {
              cubit.stream.listen((CatalogState state) {
                SystemNavigator.routeInformationUpdated(
                  uri: CatalogQuery.write(Uri.base, state),
                  replace: true,
                );
              });
            }
            return cubit;
          },
        ),
        BlocProvider<FavoritesCubit>(
          create: (BuildContext context) {
            return FavoritesCubit()..load();
          },
        ),
        BlocProvider<CartCubit>(
          create: (BuildContext context) {
            return CartCubit()..load();
          },
        ),
        BlocProvider<ThemeModeCubit>(
          create: (BuildContext context) {
            return ThemeModeCubit()..load();
          },
        ),
      ],
      child: child,
    );
  }
}

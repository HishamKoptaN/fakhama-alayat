import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';

import 'package:fakhama_alayat/features/home/present/cubit/catalog_cubit.dart';
import 'package:fakhama_alayat/features/home/present/cubit/catalog_query.dart';

// يوفّر كيوبت الكتالوج ويزامن حالته مع رابط الصفحة على الويب.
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
    return BlocProvider<CatalogCubit>(
      create: (BuildContext context) {
        final CatalogCubit cubit = CatalogCubit(CatalogQuery.read(initialUri));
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
      child: child,
    );
  }
}

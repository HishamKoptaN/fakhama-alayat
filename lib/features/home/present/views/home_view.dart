import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';

import 'package:fakhama_alayat/features/home/domain/entities/store_brand.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_category.dart';
import 'package:fakhama_alayat/features/home/present/cubit/catalog_cubit.dart';
import 'package:fakhama_alayat/features/home/present/cubit/catalog_query.dart';

import 'widgets/home/home_app_bar.dart';
import 'widgets/home/home_body.dart';

// الصفحة الرئيسية للموقع: بطل وماركات وأقسام وكتالوج وتواصل في تمرير واحد.
class HomeView extends StatefulWidget {
  const HomeView({super.key, this.initialUri});

  // رابط ابتدائي اختياري للاختبارات؛ الافتراضي هو رابط الصفحة الحالي.
  final Uri? initialUri;

  @override
  State<HomeView> createState() {
    return _HomeViewState();
  }
}

class _HomeViewState extends State<HomeView> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _topKey = GlobalKey();
  final GlobalKey _brandsKey = GlobalKey();
  final GlobalKey _catalogKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();
  late final Uri _initialUri;

  @override
  void initState() {
    super.initState();
    _initialUri = widget.initialUri ?? Uri.base;
    // رابط مشترك فيه فلاتر: ينزل بالصفحة مباشرة إلى الكتالوج.
    if (CatalogQuery.read(_initialUri).hasFilters) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scrollTo(_catalogKey);
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollTo(GlobalKey key) {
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

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) {
        final CatalogCubit cubit = CatalogCubit(CatalogQuery.read(_initialUri));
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
      child: Builder(
        builder: (BuildContext context) {
          final bool isWide = MediaQuery.sizeOf(context).width >= 700;
          return Scaffold(
            appBar: HomeAppBar(
              isWide: isWide,
              onHomeTap: () {
                _scrollTo(_topKey);
              },
              onBrandsTap: () {
                _scrollTo(_brandsKey);
              },
              onCatalogTap: () {
                _scrollTo(_catalogKey);
              },
              onContactTap: () {
                _scrollTo(_contactKey);
              },
            ),
            body: HomeBody(
              controller: _scrollController,
              topKey: _topKey,
              brandsKey: _brandsKey,
              catalogKey: _catalogKey,
              contactKey: _contactKey,
              onBrowseProducts: () {
                _scrollTo(_catalogKey);
              },
              onBrandTap: (StoreBrand brand) {
                context.read<CatalogCubit>().selectBrand(brand);
                _scrollTo(_catalogKey);
              },
              onCategoryTap: (StoreCategory category) {
                context.read<CatalogCubit>().selectCategory(category);
                _scrollTo(_catalogKey);
              },
            ),
          );
        },
      ),
    );
  }
}

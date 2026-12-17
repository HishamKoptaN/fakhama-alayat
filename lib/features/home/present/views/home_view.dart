import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:fakhama_alayat/features/home/domain/entities/store_brand.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_category.dart';
import 'package:fakhama_alayat/features/home/present/cubit/catalog_cubit.dart';
import 'package:fakhama_alayat/features/home/present/cubit/catalog_query.dart';

import 'home_sections.dart';
import 'widgets/home/catalog_scope.dart';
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
  final HomeSections _sections = HomeSections();
  late final Uri _initialUri;

  @override
  void initState() {
    super.initState();
    _initialUri = widget.initialUri ?? Uri.base;
    // رابط مشترك فيه فلاتر: ينزل بالصفحة مباشرة إلى الكتالوج.
    if (CatalogQuery.read(_initialUri).hasFilters) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _sections.scrollTo(_sections.catalog);
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CatalogScope(
      initialUri: _initialUri,
      child: Builder(
        builder: (BuildContext context) {
          final bool isWide = MediaQuery.sizeOf(context).width >= 700;
          return Scaffold(
            appBar: HomeAppBar(
              isWide: isWide,
              onHomeTap: () {
                _sections.scrollTo(_sections.top);
              },
              onBrandsTap: () {
                _sections.scrollTo(_sections.brands);
              },
              onCatalogTap: () {
                _sections.scrollTo(_sections.catalog);
              },
              onContactTap: () {
                _sections.scrollTo(_sections.contact);
              },
            ),
            body: HomeBody(
              controller: _scrollController,
              topKey: _sections.top,
              brandsKey: _sections.brands,
              catalogKey: _sections.catalog,
              contactKey: _sections.contact,
              onBrowseProducts: () {
                _sections.scrollTo(_sections.catalog);
              },
              onBrandTap: (StoreBrand brand) {
                context.read<CatalogCubit>().selectBrand(brand);
                _sections.scrollTo(_sections.catalog);
              },
              onCategoryTap: (StoreCategory category) {
                context.read<CatalogCubit>().selectCategory(category);
                _sections.scrollTo(_sections.catalog);
              },
            ),
          );
        },
      ),
    );
  }
}

import 'package:flutter_test/flutter_test.dart';
import 'package:fakhama_alayat/features/home/data/catalog_data.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_brand.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_category.dart';
import 'package:fakhama_alayat/features/home/domain/entities/store_product.dart';
import 'package:fakhama_alayat/features/home/present/cubit/catalog_cubit.dart';
import 'package:fakhama_alayat/features/home/present/cubit/catalog_query.dart';

void main() {
  test('قراءة الفلاتر من الرابط', () {
    final CatalogState state = CatalogQuery.read(
      Uri.parse(
        'https://site.dev/?brand=dice&category=men&q=%D8%A8%D9%88%D9%83%D8%B3%D8%B1',
      ),
    );
    expect(state.brand, StoreBrand.dice);
    expect(state.category, StoreCategory.men);
    expect(state.query, 'بوكسر');
  });

  test('القيم غير المعروفة في الرابط تُتجاهل', () {
    final CatalogState state = CatalogQuery.read(
      Uri.parse('https://site.dev/?brand=unknown&category=99'),
    );
    expect(state.brand, isNull);
    expect(state.category, isNull);
  });

  test('قراءة وكتابة رابط منتج محدد', () {
    final Uri base = Uri.parse('https://site.dev/?brand=dice');
    final Uri productLink = CatalogQuery.writeProductId(
      base,
      'cottonil-men-boxer',
    );
    expect(productLink.queryParameters['product'], 'cottonil-men-boxer');
    expect(productLink.queryParameters['brand'], 'dice');
    expect(CatalogQuery.readProductId(productLink), 'cottonil-men-boxer');
    expect(CatalogQuery.readProductId(base), isNull);
  });

  test('رسالة الاستفسار تضم رابط المنتج', () {
    final StoreProduct product = catalogProducts.first;
    final String message = productInquiryMessage(product);
    expect(message, contains(product.name));
    expect(message, contains('product=${product.id}'));
  });

  test('hasFilters يتحقق من وجود أي فلتر', () {
    expect(const CatalogState().hasFilters, isFalse);
    expect(const CatalogState(brand: StoreBrand.dice).hasFilters, isTrue);
    expect(const CatalogState(category: StoreCategory.men).hasFilters, isTrue);
    expect(const CatalogState(query: 'قطن').hasFilters, isTrue);
  });

  test('ترتيب الكتالوج يُقرأ ويُكتب في الرابط', () {
    final Uri link = CatalogQuery.write(
      Uri.parse('https://site.dev/'),
      const CatalogState(sort: CatalogSort.priceAsc),
    );
    expect(link.queryParameters['sort'], 'priceAsc');
    expect(CatalogQuery.read(link).sort, CatalogSort.priceAsc);

    final Uri cleared = CatalogQuery.write(link, const CatalogState());
    expect(cleared.queryParameters.containsKey('sort'), isFalse);
  });

  test('كتابة الفلاتر في الرابط ثم إزالتها عند المسح', () {
    final Uri base = Uri.parse('https://site.dev/');
    final Uri filtered = CatalogQuery.write(
      base,
      const CatalogState(
        brand: StoreBrand.cottonil,
        category: StoreCategory.kids,
        query: 'قطن',
      ),
    );
    expect(filtered.queryParameters['brand'], 'cottonil');
    expect(filtered.queryParameters['category'], 'kids');
    expect(filtered.queryParameters['q'], 'قطن');

    final Uri cleared = CatalogQuery.write(filtered, const CatalogState());
    expect(cleared.queryParameters, isEmpty);
    expect(cleared.hasQuery, isFalse);
  });
}

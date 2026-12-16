import 'package:fakhama_alayat/features/home/domain/entities/store_product.dart';

// منتجات كالفن كلاين المبدئية: تُستبدل وتُستكمل بتشكيلة المحل الفعلية.
// الأسعار الحالية مؤقتة للمعاينة فقط، وتُستبدل بأسعار المحل الفعلية.
const List<StoreProduct> calvinKleinProducts = <StoreProduct>[
  StoreProduct(
    id: 'ck-men-boxer-waistband',
    name: 'بوكسر كالفن كلاين بحزام مطبوع',
    brand: .calvinKlein,
    category: .men,
    sizes: 'M - XL',
    description: 'بوكسر رجالي بحزام مطبوع وقصّة عصرية.',
    priceLabel: '250 جنيه',
  ),
  StoreProduct(
    id: 'ck-men-boxer-pack',
    name: 'طقم بوكسرات كالفن كلاين',
    brand: .calvinKlein,
    category: .men,
    sizes: 'M - XL',
    description: 'طقم بوكسرات رجالي بأكثر من قطعة.',
    priceLabel: '450 جنيه',
  ),
  StoreProduct(
    id: 'ck-men-home',
    name: 'ملابس بيت كالفن كلاين',
    brand: .calvinKlein,
    category: .homewear,
    sizes: 'M - XL',
    description: 'قطع بيت رجالية خفيفة بتصميم بسيط.',
    priceLabel: '550 جنيه',
  ),
];

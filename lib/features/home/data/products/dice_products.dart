import 'package:fakhama_alayat/features/home/domain/entities/store_product.dart';

// منتجات دايس المبدئية: تُستبدل وتُستكمل بتشكيلة المحل الفعلية.
// الأسعار الحالية مؤقتة للمعاينة فقط، وتُستبدل بأسعار المحل الفعلية.
const List<StoreProduct> diceProducts = <StoreProduct>[
  StoreProduct(
    id: 'dice-men-boxer',
    name: 'بوكسر دايس رجالي',
    brand: .dice,
    category: .men,
    sizes: 'M - 2XL',
    description: 'بوكسر دايس عملي بقصّة مريحة.',
    priceLabel: '85 جنيه',
  ),
  StoreProduct(
    id: 'dice-men-pajama',
    name: 'بيجاما رجالي دايس',
    brand: .dice,
    category: .homewear,
    sizes: 'M - 2XL',
    description: 'بيجاما رجالية خفيفة للبيت والنوم.',
    priceLabel: '399 جنيه',
  ),
  StoreProduct(
    id: 'dice-women-pajama',
    name: 'بيجاما حريمي دايس',
    brand: .dice,
    category: .women,
    sizes: 'M - 2XL',
    description: 'بيجاما حريمي شبابية بخامة مريحة.',
    priceLabel: '379 جنيه',
  ),
  StoreProduct(
    id: 'dice-kids-boxer',
    name: 'بوكسر أطفال دايس',
    brand: .dice,
    category: .kids,
    sizes: 'حسب السن',
    description: 'بوكسر أطفال قطن بألوان مختلفة.',
    priceLabel: '55 جنيه',
  ),
  StoreProduct(
    id: 'dice-women-winter',
    name: 'دفاية حريمي شتوية',
    brand: .dice,
    category: .winter,
    sizes: 'M - 2XL',
    description: 'دفاية حريمي ثقيلة لأيام الشتاء الباردة.',
    priceLabel: '499 جنيه',
  ),
];

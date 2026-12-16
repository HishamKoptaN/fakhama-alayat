import 'package:fakhama_alayat/features/home/domain/entities/store_product.dart';

// منتجات قطنيل المبدئية: تُستبدل وتُستكمل بتشكيلة المحل الفعلية.
// الأسعار الحالية مؤقتة للمعاينة فقط، وتُستبدل بأسعار المحل الفعلية.
const List<StoreProduct> cottonilProducts = <StoreProduct>[
  StoreProduct(
    id: 'cottonil-men-boxer',
    name: 'بوكسر قطن رجالي',
    brand: .cottonil,
    category: .men,
    sizes: 'M - 3XL',
    description: 'بوكسر رجالي قطن مريح للاستخدام اليومي.',
    priceLabel: '75 جنيه',
  ),
  StoreProduct(
    id: 'cottonil-men-vest',
    name: 'فانلة داخلي رجالي',
    brand: .cottonil,
    category: .men,
    sizes: 'M - 3XL',
    description: 'فانلة قطن داخلية خفيفة تحت الملابس.',
    priceLabel: '65 جنيه',
  ),
  StoreProduct(
    id: 'cottonil-women-pajama',
    name: 'طقم بيجاما حريمي قطن',
    brand: .cottonil,
    category: .homewear,
    sizes: 'M - 2XL',
    description: 'بيجاما حريمي قطن بخامة ناعمة للبيت.',
    priceLabel: '350 جنيه',
  ),
  StoreProduct(
    id: 'cottonil-kids-set',
    name: 'طقم أطفال قطن داخلي',
    brand: .cottonil,
    category: .kids,
    sizes: 'حسب السن',
    description: 'طقم قطن للأطفال مريح على الجلد.',
    priceLabel: '180 جنيه',
  ),
  StoreProduct(
    id: 'cottonil-men-winter',
    name: 'طقم دفاية رجالي شتوي',
    brand: .cottonil,
    category: .winter,
    sizes: 'M - 3XL',
    description: 'دفاية شتوية ثقيلة للبرد الشديد.',
    priceLabel: '450 جنيه',
  ),
];

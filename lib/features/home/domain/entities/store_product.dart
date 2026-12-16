import 'store_brand.dart';
import 'store_category.dart';

// منتج واحد في كتالوج المحل. السعر اختياري: يُترك فارغاً ويظهر للعميل
// أن السعر والتوافر يُستفسران من المحل، حتى تُستكمل أسعار المحل الفعلية.
class StoreProduct {
  const StoreProduct({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.sizes,
    required this.description,
    this.priceLabel,
  });

  final String id;
  final String name;
  final StoreBrand brand;
  final StoreCategory category;
  final String sizes;
  final String description;
  final String? priceLabel;

  String get inquiryMessage {
    return 'أهلاً فخامة العياط، عايز أستفسر عن: $name (${brand.latinLabel}) - المقاسات المتاحة: $sizes';
  }
}

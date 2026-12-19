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
    this.price,
    this.imageUrl,
  });

  // بناء منتج من عنصر داخل ملف بيانات المنتجات.
  factory StoreProduct.fromJson(Map<String, dynamic> json) {
    return StoreProduct(
      id: json['id'] as String,
      name: json['name'] as String,
      brand: StoreBrand.values.byName(json['brand'] as String),
      category: StoreCategory.values.byName(json['category'] as String),
      sizes: json['sizes'] as String,
      description: json['description'] as String,
      price: json['price'] as num?,
      imageUrl: json['imageUrl'] as String?,
    );
  }

  final String id;
  final String name;
  final StoreBrand brand;
  final StoreCategory category;
  final String sizes;
  final String description;

  // سعر المنتج بالجنيه إن توفر؛ يظهر منسقاً ويُحسب به إجمالي السلة.
  final num? price;

  // رابط صورة المنتج (وسائط Cloudinary) إن توفرت.
  final String? imageUrl;

  String? get priceLabel {
    if (price == null) {
      return null;
    }
    return '${price!.toStringAsFixed(0)} جنيه';
  }

  String get inquiryMessage {
    return 'أهلاً فخامة العياط، عايز أستفسر عن: $name (${brand.latinLabel}) - المقاسات المتاحة: $sizes';
  }
}

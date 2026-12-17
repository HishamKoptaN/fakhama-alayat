import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:fakhama_alayat/features/home/present/cubit/catalog_query.dart';

// زر نسخ رابط مباشر لمنتج محدد.
class ProductShareButton extends StatelessWidget {
  const ProductShareButton({super.key, required this.productId});

  final String productId;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'نسخ رابط المنتج',
      onPressed: () {
        _copyLink(context);
      },
      icon: const FaIcon(FontAwesomeIcons.shareNodes),
    );
  }

  // نسخ رابط يفتح هذا المنتج مباشرة مع بقاء فلاتر الصفحة.
  Future<void> _copyLink(BuildContext context) async {
    final Uri link = CatalogQuery.writeProductId(Uri.base, productId);
    await Clipboard.setData(ClipboardData(text: link.toString()));
    if (!context.mounted) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم نسخ رابط المنتج')),
    );
  }
}

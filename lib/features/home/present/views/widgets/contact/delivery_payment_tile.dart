import 'package:material_ui/material_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:fakhama_alayat/config/store_config.dart';

// بلاطة التوصيل والدفع: تظهر فقط عند استكمال بياناتها من المحل.
class DeliveryPaymentTile extends StatelessWidget {
  const DeliveryPaymentTile({super.key});

  @override
  Widget build(BuildContext context) {
    if (!StoreConfig.hasDeliveryAreas && !StoreConfig.hasPaymentMethods) {
      return const SizedBox.shrink();
    }
    final List<String> lines = <String>[];
    if (StoreConfig.hasDeliveryAreas) {
      lines.add('التوصيل: ${StoreConfig.deliveryAreas}');
    }
    if (StoreConfig.hasPaymentMethods) {
      lines.add('الدفع: ${StoreConfig.paymentMethods}');
    }
    return ListTile(
      contentPadding: .zero,
      leading: const FaIcon(FontAwesomeIcons.truckFast),
      title: Text(
        'التوصيل والدفع',
        style: Theme.of(context).textTheme.titleMedium,
      ),
      subtitle: Text(lines.join('\n')),
    );
  }
}

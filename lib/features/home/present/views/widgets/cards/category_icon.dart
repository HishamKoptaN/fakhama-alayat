import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:fakhama_alayat/features/home/domain/entities/store_category.dart';

// أيقونة كل قسم من أقسام الكتالوج.
FaIconData iconForCategory(StoreCategory category) {
  switch (category) {
    case .men:
      return FontAwesomeIcons.person;
    case .women:
      return FontAwesomeIcons.personDress;
    case .kids:
      return FontAwesomeIcons.baby;
    case .homewear:
      return FontAwesomeIcons.bed;
    case .winter:
      return FontAwesomeIcons.snowflake;
  }
}

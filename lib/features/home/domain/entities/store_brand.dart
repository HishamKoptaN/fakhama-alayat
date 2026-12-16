// الماركات الظاهرة في لوجو المحل على فيسبوك.
enum StoreBrand { cottonil, dice, calvinKlein }

extension StoreBrandLabel on StoreBrand {
  String get arabicLabel {
    switch (this) {
      case .cottonil:
        return 'قطنيل';
      case .dice:
        return 'دايس';
      case .calvinKlein:
        return 'كالفن كلاين';
    }
  }

  String get latinLabel {
    switch (this) {
      case .cottonil:
        return 'Cottonil';
      case .dice:
        return 'DICE';
      case .calvinKlein:
        return 'Calvin Klein';
    }
  }
}

class BrandInfo {
  const BrandInfo({
    required this.brand,
    required this.description,
    required this.highlights,
  });

  final StoreBrand brand;
  final String description;
  final List<String> highlights;
}

const List<BrandInfo> brandInfos = <BrandInfo>[
  BrandInfo(
    brand: .cottonil,
    description: 'ملابس داخلية وبيتي قطن للأسرة كلها.',
    highlights: <String>['قطن', 'رجالي وحريمي وأطفال', 'مقاسات متعددة'],
  ),
  BrandInfo(
    brand: .dice,
    description: 'ملابس داخلية وبيجامات وملابس بيت شبابية.',
    highlights: <String>['بيجامات', 'ملابس بيت', 'خامات مريحة'],
  ),
  BrandInfo(
    brand: .calvinKlein,
    description: 'بوكسرات وملابس داخلية بتصميم عالمي مميز.',
    highlights: <String>['بوكسرات', 'حزام مطبوع', 'تشكيلة رجالية'],
  ),
];

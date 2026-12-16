// أقسام كتالوج ملابس داخلية وبيتي معتادة لمحلات هذا النشاط.
enum StoreCategory { men, women, kids, homewear, winter }

extension StoreCategoryLabel on StoreCategory {
  String get arabicLabel {
    switch (this) {
      case .men:
        return 'رجالي';
      case .women:
        return 'حريمي';
      case .kids:
        return 'أطفال';
      case .homewear:
        return 'بيجامات وبيتي';
      case .winter:
        return 'شتوي ودفايات';
    }
  }

  String get description {
    switch (this) {
      case .men:
        return 'بوكسرات وفانلات وملابس داخلية رجالية.';
      case .women:
        return 'ملابس داخلية وبيتي حريمي قطن مريح.';
      case .kids:
        return 'ملابس داخلية وبيتي للأطفال بخامات آمنة.';
      case .homewear:
        return 'بيجامات وملابس بيت للاسترخاء في البيت.';
      case .winter:
        return 'دفايات شتوية ثقيلة للكبار والصغار.';
    }
  }
}

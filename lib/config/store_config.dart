// كل بيانات المحل في مكان واحد: أي تعديل هنا ينعكس على الموقع كله.
// تنبيه: القيم الحالية مؤقتة للمعاينة فقط (أصفار واضحة)، وتُستبدل
// ببيانات المحل الحقيقية قبل نشر الموقع، لأنها غير منشورة على فيسبوك.
class StoreConfig {
  const StoreConfig._();

  // اسم المحل كما هو على صفحة فيسبوك.
  static const String storeName = 'فخامة العياط';

  // السطر التعريفي تحت الاسم في اللوجو.
  static const String tagline = 'Cottonil | DICE | Calvin Klein';

  // رابط صفحة فيسبوك الرسمية (تم التحقق منه من رابط المشاركة الأصلي).
  static const String facebookUrl =
      'https://www.facebook.com/profile.php?id=61590251106841';

  // أرقام المعاينة المؤقتة: أصفار واضحة، وتُعامل كغير متاحة حتى تُستبدل.
  static const String _previewWhatsappNumber = '201000000000';
  static const String _previewPhoneNumber = '01000000000';

  // رقم واتساب المحل بصيغة دولية بدون علامة زائد.
  static const String whatsappNumber = _previewWhatsappNumber;

  // رقم الهاتف الظاهر للعملاء.
  static const String phoneNumber = _previewPhoneNumber;

  // العياط هي المدينة الظاهرة في اسم الصفحة، والعنوان التفصيلي الحالي مؤقت عام.
  static const String address = 'العياط، محافظة الجيزة';
  static const String addressDetails = 'وسط مدينة العياط';
  static const String workingHours = 'يوميًا من 10 صباحًا حتى 10 مساءً';

  // مؤقت للمعاينة: مناطق التوصيل، تُستبدل بمناطق المحل الفعلية.
  static const String deliveryAreas = 'العياط والقرى المجاورة';

  // مؤقت للمعاينة: وسائل الدفع، تُستبدل بوسائل المحل الفعلية.
  static const String paymentMethods = 'كاش عند الاستلام في المحل أو عند التوصيل';

  static bool get hasWhatsApp {
    return whatsappNumber.isNotEmpty &&
        whatsappNumber != _previewWhatsappNumber;
  }

  static bool get hasPhone {
    return phoneNumber.isNotEmpty && phoneNumber != _previewPhoneNumber;
  }

  static bool get hasAddressDetails {
    return addressDetails.isNotEmpty;
  }

  static bool get hasWorkingHours {
    return workingHours.isNotEmpty;
  }

  static bool get hasDeliveryAreas {
    return deliveryAreas.isNotEmpty;
  }

  static bool get hasPaymentMethods {
    return paymentMethods.isNotEmpty;
  }

  // هل ما زالت بيانات التواصل المؤقتة للمعاينة هي المعروضة؟
  static bool get isPreviewData {
    return whatsappNumber == _previewWhatsappNumber ||
        phoneNumber == _previewPhoneNumber;
  }
}

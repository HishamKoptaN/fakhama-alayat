// تحسين روابط صور Cloudinary قبل تحميلها.

// تحويلات ثابتة: صيغة تلقائية وجودة مضغوطة وعرض مناسب لبطاقات المنتجات.
const String _cloudinarySegment = 'f_auto,q_auto,w_600';
const String _cloudinaryUploadMarker = '/image/upload/';
const String _cloudinaryHost = 'res.cloudinary.com';

// يضيف تحسينات Cloudinary لرابط الصورة إن كان منها، وإلا يعيده كما هو.
String optimizedImageUrl(String url) {
  if (!url.contains(_cloudinaryHost) || url.contains('f_auto')) {
    return url;
  }
  final int markerIndex = url.indexOf(_cloudinaryUploadMarker);
  if (markerIndex < 0) {
    return url;
  }
  final int insertAt = markerIndex + _cloudinaryUploadMarker.length;
  return '${url.substring(0, insertAt)}$_cloudinarySegment/${url.substring(insertAt)}';
}

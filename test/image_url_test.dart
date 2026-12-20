import 'package:flutter_test/flutter_test.dart';
import 'package:fakhama_alayat/core/utils/image_url.dart';

void main() {
  test('يضيف تحسينات لروابط Cloudinary فقط', () {
    expect(
      optimizedImageUrl(
        'https://res.cloudinary.com/demo/image/upload/sample.jpg',
      ),
      'https://res.cloudinary.com/demo/image/upload/f_auto,q_auto,w_600/sample.jpg',
    );
    expect(
      optimizedImageUrl('https://example.com/sample.jpg'),
      'https://example.com/sample.jpg',
    );
    const String optimized =
        'https://res.cloudinary.com/demo/image/upload/f_auto,q_auto,w_600/sample.jpg';
    expect(optimizedImageUrl(optimized), optimized);
  });
}

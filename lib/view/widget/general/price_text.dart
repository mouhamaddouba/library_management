import 'package:get/get.dart';
import '../../../util/constants/const_locales.dart';

/// Currency unit used by the libraries (Syrian pound).
String priceUnit() => Get.locale == kArabicLocale ? 'ل.س' : 'SP';

/// 45000 -> "45,000 SP" (or "45,000 ل.س").
String formatPrice(num value) {
  final digits = value.round().toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(',');
    buffer.write(digits[i]);
  }
  return '$buffer ${priceUnit()}';
}

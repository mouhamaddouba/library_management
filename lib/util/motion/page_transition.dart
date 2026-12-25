import 'package:get/get.dart';
import 'motion.dart';

/// Page navigation used across the app.
///
/// Pages slide in the iOS way (with parallax on the page underneath and the
/// edge swipe to go back), only slower and softer than the default.
class AppNav {
  AppNav._();

  static Future<T?>? to<T>(dynamic page, {bool fullscreenDialog = false}) {
    return Get.to<T>(
      page,
      transition: Transition.cupertino,
      duration: Motion.page,
      fullscreenDialog: fullscreenDialog,
      preventDuplicates: false,
    );
  }

  static Future<T?>? off<T>(dynamic page) {
    return Get.off<T>(
      page,
      transition: Transition.cupertino,
      duration: Motion.page,
      preventDuplicates: false,
    );
  }

  /// Replaces the whole stack with a soft cross-fade (used after sign in
  /// and sign out, where a sideways push would feel wrong).
  static Future<T?>? offAll<T>(dynamic page) {
    return Get.offAll<T>(
      page,
      transition: Transition.fadeIn,
      duration: Motion.calm,
    );
  }
}

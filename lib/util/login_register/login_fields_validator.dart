import 'package:library_management/control/signup_signin/login_controller.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:library_management/util/login_register/email_validator.dart';
import '../../control/signup_signin/signup_controller.dart';
import 'package:get/get.dart';

String? validateLoginForms(RegisterFieldType type, String text) {
  final LoginController loginController = Get.find(
    tag: kLoginControllerTag,
  );
  if (type == RegisterFieldType.password ||
      type == RegisterFieldType.confirmPassword) {
    if (type == RegisterFieldType.password) {
      if (loginController.passwordController.text.length < 8) {
        return locale.tr('short_password');
      }
    }
  }

  if (type == RegisterFieldType.email) {
    try {
      return loginController.emailController.text.isValidEmail()
          ? null
          : locale.tr('invalid_email');
    } catch (exception) {
      return locale.tr('invalid_email');
    }
  }
  return null;
}

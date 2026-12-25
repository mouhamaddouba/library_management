import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:library_management/util/login_register/email_validator.dart';
import '../../control/signup_signin/signup_controller.dart';
import 'package:get/get.dart';

String? validateRegisterForms(RegisterFieldType type, String text) {
  final SignUpController signUpController = Get.find(
    tag: kSignupControllerTag,
  );
  if (type == RegisterFieldType.password ||
      type == RegisterFieldType.confirmPassword) {
    if (type == RegisterFieldType.password) {
      if (signUpController.passwordTextController.text.length < 8) {
        return locale.tr('short_password');
      }
    }

    if (signUpController.passwordTextController.text !=
        signUpController.confirmPasswordTextController.text) {
      return locale.tr('password_not_match');
    }
  }

  if (type == RegisterFieldType.firstName ||
      type == RegisterFieldType.lastName) {
    if (signUpController.firstNameTextController.text.length < 2 ||
        signUpController.lastNameTextController.text.length < 2) {
      return locale.tr('name_too_short');
    }
  }

  if (type == RegisterFieldType.age) {
    if (signUpController.ageTextController.text.isEmpty) {
      return locale.tr('enter_your_age');
    }
  }

  if (type == RegisterFieldType.email) {
    try {
      return signUpController.emailTextController.text.isValidEmail()
          ? null
          : locale.tr('invalid_email');
    } catch (exception) {
      return locale.tr('invalid_email');
    }
  }
  return null;
}

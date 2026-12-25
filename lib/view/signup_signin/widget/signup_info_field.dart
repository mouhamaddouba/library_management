import 'package:library_management/util/ui/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:library_management/util/constants/const_controller_tags.dart';
import '../../../control/signup_signin/signup_controller.dart';
import 'package:get/get.dart';
import '../../../util/login_register/register_fields_validator.dart';
import '../../widget/general/app_text_field.dart';

class RegisterInfoField extends StatelessWidget {
  const RegisterInfoField({required this.type, super.key});
  final RegisterFieldType type;

  @override
  Widget build(BuildContext context) {
    final SignUpController c = Get.find(tag: kSignupControllerTag);
    final (controller, label, icon, keyboard) = switch (type) {
      RegisterFieldType.firstName => (
        c.firstNameTextController,
        'first_name',
        Icons.person_outline_rounded,
        TextInputType.name,
      ),
      RegisterFieldType.lastName => (
        c.lastNameTextController,
        'last_name',
        null,
        TextInputType.name,
      ),
      RegisterFieldType.age => (
        c.ageTextController,
        'age',
        Icons.cake_outlined,
        TextInputType.number,
      ),
      RegisterFieldType.email => (
        c.emailTextController,
        'email',
        Icons.alternate_email_rounded,
        TextInputType.emailAddress,
      ),
      RegisterFieldType.password => (
        c.passwordTextController,
        'password',
        Icons.lock_outline_rounded,
        TextInputType.visiblePassword,
      ),
      RegisterFieldType.confirmPassword => (
        c.confirmPasswordTextController,
        'confirm_password',
        Icons.lock_reset_rounded,
        TextInputType.visiblePassword,
      ),
    };
    final isPassword =
        type == RegisterFieldType.password ||
        type == RegisterFieldType.confirmPassword;
    return AppTextField(
      controller: controller,
      label: locale.tr(label),
      icon: icon,
      keyboardType: keyboard,
      isPassword: isPassword,
      textInputAction: type == RegisterFieldType.confirmPassword
          ? TextInputAction.done
          : TextInputAction.next,
      validator: (text) => validateRegisterForms(type, text ?? ''),
    );
  }
}

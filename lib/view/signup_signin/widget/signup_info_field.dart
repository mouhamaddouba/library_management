import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:library_management/util/constants/const_controller_tags.dart';
import '../../../control/signup_signin/signup_controller.dart';
import 'package:get/get.dart';
import '../../../util/login_register/register_fields_validator.dart';

class RegisterInfoField extends StatefulWidget {
  const RegisterInfoField({required this.type, Key? key}) : super(key: key);
  final RegisterFieldType type;

  @override
  State<RegisterInfoField> createState() => _RegisterInfoFieldState();
}

class _RegisterInfoFieldState extends State<RegisterInfoField> {
  bool obscureText = false;
  final SignUpController signUpController = Get.find(tag: kSignupControllerTag);
  late TextEditingController fieldController;

  @override
  void initState() {
    if (widget.type == RegisterFieldType.password ||
        widget.type == RegisterFieldType.confirmPassword) {
      obscureText = true;
    }

    if (widget.type == RegisterFieldType.firstName) {
      fieldController = signUpController.firstNameTextController;
    }

    if (widget.type == RegisterFieldType.lastName) {
      fieldController = signUpController.lastNameTextController;
    }

    if (widget.type == RegisterFieldType.age) {
      fieldController = signUpController.ageTextController;
    }

    if (widget.type == RegisterFieldType.email) {
      fieldController = signUpController.emailTextController;
    }

    if (widget.type == RegisterFieldType.password) {
      fieldController = signUpController.passwordTextController;
    }

    if (widget.type == RegisterFieldType.confirmPassword) {
      fieldController = signUpController.confirmPasswordTextController;
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (text) => validateRegisterForms(widget.type, text ?? ''),
      controller: fieldController,
      obscureText: obscureText,
      keyboardType: widget.type == RegisterFieldType.firstName
          ? TextInputType.name
          : widget.type == RegisterFieldType.lastName
              ? TextInputType.name
              : widget.type == RegisterFieldType.age
                  ? TextInputType.number
                  : widget.type == RegisterFieldType.email
                      ? TextInputType.emailAddress
                      : TextInputType.visiblePassword,
      decoration: InputDecoration(
          hintText: locale.tr(widget.type == RegisterFieldType.firstName
              ? 'first_name'
              : widget.type == RegisterFieldType.lastName
                  ? 'last_name'
                  : widget.type == RegisterFieldType.age
                      ? 'age'
                      : widget.type == RegisterFieldType.email
                          ? 'email'
                          : widget.type == RegisterFieldType.password
                              ? 'password'
                              : 'confirm_password'),
          suffixIcon: widget.type == RegisterFieldType.password ||
                  widget.type == RegisterFieldType.confirmPassword
              ? IconButton(
                  onPressed: () => setState(() {
                        obscureText = !obscureText;
                      }),
                  icon: Icon(
                    obscureText
                        ? Icons.remove_red_eye_rounded
                        : Icons.remove_red_eye_outlined,
                    color: Theme.of(context).primaryColor,
                  ))
              : null),
    );
  }
}

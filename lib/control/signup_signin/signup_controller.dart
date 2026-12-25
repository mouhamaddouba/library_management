import '../../util/api/app_dio.dart';
import 'package:flutter/foundation.dart';
import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as network;
import 'package:library_management/control/signup_signin/login_controller.dart';
import 'package:library_management/model/login_model.dart';
import 'package:library_management/util/show_dialog.dart';
import '../../util/api/api_links.dart';
import 'package:easy_localization/easy_localization.dart' as locale;

enum RegisterFieldType {
  firstName,
  lastName,
  age,
  email,
  password,
  confirmPassword,
}

class SignUpController extends GetxController {
  late final TextEditingController firstNameTextController;
  late final TextEditingController lastNameTextController;
  late final TextEditingController ageTextController;
  late final TextEditingController emailTextController;
  late final TextEditingController passwordTextController;
  late final TextEditingController confirmPasswordTextController;

  final formKey = GlobalKey<FormState>();
  RxBool loadingData = false.obs;

  Future<void> registerUser() async {
    try {
      if (!formKey.currentState!.validate()) {
        return;
      }
      loadingData.value = true;
      final dio = createDio();
      final response = await dio.post(
        ApiLinks.domainLink + ApiLinks.registerLink,
        data: {
          "firstName": firstNameTextController.text,
          "lastName": lastNameTextController.text,
          "email": emailTextController.text,
          "age": int.tryParse(ageTextController.text),
          "password": passwordTextController.text,
          "passwordConfirm": confirmPasswordTextController.text,
        },
      );

      if (kDebugMode) {
        debugPrint('${response.data}');
      }

      User user = User.fromJson(response.data['data']);
      final LoginController loginController = LoginController();
      await loginController.loginUser(
        email: user.email,
        pass: passwordTextController.text,
      );
    } catch (exception) {
      if (kDebugMode) {
        debugPrint('$exception');
      }
      if (exception is network.DioException) {
        final dioError = exception;
        if (dioError.response?.statusCode == 400) {
          /// entered data not valid
          showAppDialog(locale.tr('credentials_not_valid'));
        } else if (dioError.response?.statusCode == 409) {
          /// user exists
          showAppDialog(locale.tr('user_already_exists'));
        } else {
          showAppDialog(
            locale.tr('default_error_message'),
            icon: Icons.cloud_off_rounded,
          );
        }
      }
    }
    loadingData.value = false;
  }

  @override
  void onInit() {
    firstNameTextController = TextEditingController();
    lastNameTextController = TextEditingController();
    ageTextController = TextEditingController();
    emailTextController = TextEditingController();
    passwordTextController = TextEditingController();
    confirmPasswordTextController = TextEditingController();
    super.onInit();
  }

  @override
  void onClose() {
    firstNameTextController.dispose();
    lastNameTextController.dispose();
    ageTextController.dispose();
    emailTextController.dispose();
    passwordTextController.dispose();
    confirmPasswordTextController.dispose();
    super.onClose();
  }
}

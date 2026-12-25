import '../../util/api/app_dio.dart';
import 'package:flutter/foundation.dart';
import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as network;
import 'package:library_management/control/global/user_controller.dart';
import 'package:library_management/util/api/api_links.dart';
import 'package:library_management/util/show_dialog.dart';
import '../../model/login_model.dart';
import '../../util/constants/const_controller_tags.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import '../../util/initial_screen_getter.dart';

class LoginController extends GetxController {
  late final TextEditingController emailController;
  late final TextEditingController passwordController;

  RxBool obscurePass = true.obs;

  RxBool loadingData = false.obs;
  final formKey = GlobalKey<FormState>();

  Future<void> loginUser({String? email, String? pass}) async {
    try {
      if (!(formKey.currentState?.validate() ?? true)) {
        return;
      }
      loadingData.value = true;
      final dio = createDio();
      final response = await dio.post(
        ApiLinks.domainLink + ApiLinks.loginLink,
        data: {
          'email': email ?? emailController.text,
          'password': pass ?? passwordController.text,
        },
      );

      LoginModel loginModel = LoginModel.fromJson(response.data);
      final UserController userController = Get.find(tag: kUserControllerTag);
      await userController.saveUserData(loginModel.data);
      await initialScreenGetter();
    } catch (exception) {
      if (kDebugMode) {
        debugPrint('$exception');
      }
      if (exception is network.DioException) {
        final dioError = exception;
        if (dioError.response?.statusCode == 400 ||
            dioError.response?.statusCode == 401) {
          showAppDialog(
            locale.tr('credentials_not_valid'),
            icon: Icons.lock_outline_rounded,
          );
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

  /// fills the demo account of the bundled server
  void fillDemoAccount({bool librarian = false}) {
    emailController.text = librarian
        ? 'librarian@maktabty.app'
        : 'demo@maktabty.app';
    passwordController.text = '12345678';
  }

  @override
  void onInit() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
    super.onInit();
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}

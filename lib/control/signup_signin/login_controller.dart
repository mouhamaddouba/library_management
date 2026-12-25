import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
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
      network.Dio dio = network.Dio();
      network.Response response = await dio.post(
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
        print(exception);
      }
      if (exception is network.DioError) {
        network.DioError dioError = exception;
        if (dioError.response?.statusCode == 400 ||
            dioError.response?.statusCode == 401) {
          showAppDialog(locale.tr('credentials_not_valid'));
        }
      }
    }
    loadingData.value = false;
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

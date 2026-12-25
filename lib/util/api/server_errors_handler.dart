import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:library_management/control/global/user_controller.dart';
import 'package:get/get.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';

void serverErrorsHandler(dynamic exception) {
  if (kDebugMode) {
    debugPrint('$exception');
  }
  if (exception is DioException) {
    if (kDebugMode) {
      debugPrint('${exception.response}');
    }
    if (exception.response?.statusCode == 401) {
      /// credentials error
      final UserController userController = Get.find(tag: kUserControllerTag);
      userController.signoutUser();
    }
  }
}

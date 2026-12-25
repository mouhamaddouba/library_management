import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:library_management/control/global/user_controller.dart';
import 'package:get/get.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';

serverErrorsHandler(dynamic exception) {
  if (kDebugMode) {
    print(exception);
  }
  if (exception is DioError) {
    DioError dioError = exception;
    if (kDebugMode) {
      print(dioError.response!);
    }
    if (dioError.response?.statusCode == 401) {
      /// credentials error
      final UserController userController = Get.find(tag: kUserControllerTag);
      userController.signoutUser();
    }
  }
}

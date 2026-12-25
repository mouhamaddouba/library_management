import '../../util/api/app_dio.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as network;
import 'package:library_management/control/global/user_controller.dart';
import 'package:library_management/model/libraries_model.dart';
import 'package:library_management/util/api/server_errors_handler.dart';

import '../../util/api/api_links.dart';
import '../../util/constants/const_controller_tags.dart';

class LibrariesController extends GetxController {
  bool loadingData = true;
  bool hasError = false;
  LibrariesModel? libraries;

  Future<void> getAvailLibraries() async {
    try {
      loadingData = true;
      hasError = false;
      update();
      final dio = createDio();
      final UserController userController = Get.find(tag: kUserControllerTag);
      final response = await dio.get(
        ApiLinks.domainLink + ApiLinks.librariesLink,
        options: network.Options(
          headers: {
            "Authorization": "Bearer ${userController.userData!.accessToken}",
          },
        ),
      );
      libraries = LibrariesModel.fromJson(response.data);

      loadingData = false;
      update();
    } catch (exception) {
      loadingData = false;
      hasError = true;
      update();
      serverErrorsHandler(exception);
    }
  }

  @override
  void onInit() {
    getAvailLibraries();
    super.onInit();
  }
}

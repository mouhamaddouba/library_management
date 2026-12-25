import '../../util/api/app_dio.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as network;
import 'package:library_management/control/global/user_controller.dart';
import 'package:library_management/model/libraries_model.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import '../../util/api/api_links.dart';
import '../../util/api/server_errors_handler.dart';

class LibraryBooksController extends GetxController {
  bool loadingData = true;
  bool hasError = false;

  SingleLibrary? library;

  Future<void> getLibrarianBooks() async {
    try {
      loadingData = true;
      hasError = false;
      update();
      final UserController userController = Get.find(tag: kUserControllerTag);
      String libraryId = userController.userData!.user.libraryId!;

      final dio = createDio();
      final response = await dio.get(
        '${ApiLinks.domainLink}${ApiLinks.librariesLink}/$libraryId',
        options: network.Options(
          headers: {
            "Authorization": "Bearer ${userController.userData!.accessToken}",
          },
        ),
      );
      library = SingleLibrary.fromJson(response.data['data']);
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
    getLibrarianBooks();
    super.onInit();
  }
}

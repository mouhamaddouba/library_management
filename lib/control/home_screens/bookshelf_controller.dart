import '../../util/api/app_dio.dart';
import 'package:get/get.dart';
import 'package:library_management/control/global/user_controller.dart';
import 'package:dio/dio.dart' as network;
import 'package:library_management/util/api/server_errors_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../model/bookshelf_model.dart';
import '../../util/api/api_links.dart';
import '../../util/constants/const_controller_tags.dart';

class BookshelfController extends GetxController {
  bool loadingData = true;
  bool hasError = false;
  BookshelfModel? bookshelfData;

  Future<void> updateBooksReadPercentages() async {
    for (var book in bookshelfData!.data) {
      SharedPreferences preferences = await SharedPreferences.getInstance();
      book.book.readPercentage.value = preferences.getDouble(book.id) ?? 0.0;
    }
  }

  Future<void> getOwnedBooks() async {
    try {
      loadingData = true;
      hasError = false;
      update();
      final dio = createDio();
      final UserController userController = Get.find(tag: kUserControllerTag);
      final response = await dio.get(
        ApiLinks.domainLink + ApiLinks.bookshelfBooksLink,
        options: network.Options(
          headers: {
            "Authorization": "Bearer ${userController.userData!.accessToken}",
          },
        ),
      );
      bookshelfData = BookshelfModel.fromJson(response.data);

      await updateBooksReadPercentages();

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
    getOwnedBooks();
    super.onInit();
  }
}

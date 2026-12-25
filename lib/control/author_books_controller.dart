import '../util/api/app_dio.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as network;
import 'package:library_management/control/global/user_controller.dart';
import 'package:library_management/util/api/server_errors_handler.dart';
import '../model/books_model.dart';
import '../util/api/api_links.dart';
import '../util/constants/const_controller_tags.dart';

class AuthorBooksController extends GetxController {
  AuthorBooksController(this.authorId);
  final String authorId;
  bool loadingData = true;
  bool hasError = false;
  List<SingleBook> authorBooks = [];

  /// get the books of single author
  Future<void> getAuthorBooks() async {
    try {
      loadingData = true;
      hasError = false;
      update();

      final dio = createDio();
      final UserController userController = Get.find(tag: kUserControllerTag);
      final response = await dio.get(
        '${ApiLinks.domainLink}${ApiLinks.authorsLink}/$authorId${ApiLinks.booksLink}',
        options: network.Options(
          headers: {
            "Authorization": "Bearer ${userController.userData!.accessToken}",
          },
        ),
      );

      BooksModel booksModel = BooksModel.fromJson(response.data);
      authorBooks = booksModel.data;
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
    getAuthorBooks();
    super.onInit();
  }
}

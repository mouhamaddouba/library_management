import 'package:library_management/control/global/user_controller.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import '../purchase_book_sheet.dart';
import 'package:dio/dio.dart' as network;
import 'api_links.dart';
import 'app_dio.dart';
import 'server_errors_handler.dart';
import 'package:get/get.dart';

Future<bool> makePurchase({
  required PurchaseType purchaseType,
  required double purchasePrice,
  required String bookId,
}) async {
  try {
    final dio = createDio();
    final UserController userController = Get.find(tag: kUserControllerTag);
    await dio.post(
      ApiLinks.domainLink + ApiLinks.bookshelfBooksLink,
      options: network.Options(
        headers: {
          "Authorization": "Bearer ${userController.userData!.accessToken}",
        },
      ),
      data: {
        "type": purchaseType == PurchaseType.borrow ? "borrow" : "buy",
        "book": bookId,
        "price": purchasePrice,
      },
    );

    return true;
  } catch (exception) {
    serverErrorsHandler(exception);
    return false;
  }
}

import 'package:get/get.dart';
import 'package:dio/dio.dart' as network;
import 'package:library_management/control/global/user_controller.dart';
import '../../model/bookshelf_model.dart';
import '../../util/api/api_links.dart';
import '../../util/api/app_dio.dart';
import '../../util/api/server_errors_handler.dart';
import '../../util/constants/const_controller_tags.dart';

enum RequestDecision { pending, accepted, declined }

/// Purchases and borrowings made at the librarian's library
/// (`GET /bookings` answers with the library's bookings for a librarian).
class LibraryRequestsController extends GetxController {
  bool loadingData = true;
  bool hasError = false;
  List<SingleBookshelf> requests = [];
  final Map<String, RequestDecision> decisions = {};

  int get salesCount => requests.where((r) => r.type == 'buy').length;

  int get borrowCount => requests.where((r) => r.type == 'borrow').length;

  double get revenue => requests.fold(0, (sum, r) => sum + r.price);

  RequestDecision decisionOf(String id) =>
      decisions[id] ?? RequestDecision.pending;

  void decide(String id, RequestDecision decision) {
    decisions[id] = decision;
    update();
  }

  Future<void> getRequests() async {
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
      requests = BookshelfModel.fromJson(response.data).data;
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
    getRequests();
    super.onInit();
  }
}

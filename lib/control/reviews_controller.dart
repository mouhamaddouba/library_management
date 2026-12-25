import 'package:get/get.dart';
import 'package:dio/dio.dart' as network;
import 'package:library_management/control/global/user_controller.dart';
import '../model/reviews_model.dart';
import '../util/api/api_links.dart';
import '../util/api/server_errors_handler.dart';
import '../util/constants/const_controller_tags.dart';

class ReviewsController extends GetxController {
  ReviewsController(this.bookId);
  final String bookId;
  bool loadingData = true;
  bool hasError = false;
  List<SingleReview> reviews = [];

  Future<void> getBookReviews() async {
    try {
      loadingData = true;
      hasError = false;
      update();
      network.Dio dio = network.Dio();
      final UserController userController = Get.find(tag: kUserControllerTag);
      network.Response response = await dio.get(
        '${ApiLinks.domainLink}${ApiLinks.booksLink}/$bookId${ApiLinks.allReviewsLink}',
        options: network.Options(headers: {
          "Authorization": "Bearer ${userController.userData!.accessToken}"
        }),
      );

      ReviewsModel reviewsModel = ReviewsModel.fromJson(response.data);
      reviews = reviewsModel.data;
      loadingData = false;
      update();
    } catch (exception) {
      loadingData = false;
      hasError = true;
      update();
      serverErrorsHandler(exception);
    }
  }

  Future<void> addReview({
    required String bookId,
    required String comment,
    required int rating, // 1 => 5
  }) async {
    try {
      update();
      network.Dio dio = network.Dio();
      final UserController userController = Get.find(tag: kUserControllerTag);
      network.Response response = await dio.post(
        ApiLinks.domainLink + ApiLinks.allReviewsLink,
        options: network.Options(headers: {
          "Authorization": "Bearer ${userController.userData!.accessToken}"
        }),
        data: {"book": bookId, "comment": comment, "rating": rating},
      );

      SingleReview newReview = SingleReview.fromJson(response.data['data']);
      reviews.add(newReview);
      update();
    } catch (exception) {
      update();
      serverErrorsHandler(exception);
    }
  }

  @override
  void onInit() {
    getBookReviews();
    super.onInit();
  }
}

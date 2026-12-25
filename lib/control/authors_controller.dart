import 'package:get/get.dart';
import '../model/authors_model.dart';
import '../util/api/get_authors.dart';

class AuthorsController extends GetxController {
  bool loadingData = true;
  bool hasError = false;
  List<SingleAuthor> authors = [];

  Future<void> getAuthors() async {
    loadingData = true;
    hasError = false;
    update();
    authors = await getAuthorsList();
    loadingData = false;
    update();
  }

  @override
  void onInit() {
    getAuthors();
    super.onInit();
  }
}

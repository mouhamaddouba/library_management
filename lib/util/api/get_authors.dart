import 'package:library_management/util/api/server_errors_handler.dart';
import '../../model/authors_model.dart';
import 'api_links.dart';
import 'app_dio.dart';

Future<List<SingleAuthor>> getAuthorsList({String? singleAuthorId}) async {
  try {
    final dio = createDio();
    final response = await dio.get(
      ApiLinks.domainLink +
          ApiLinks.authorsLink +
          (singleAuthorId == null ? '' : '/$singleAuthorId'),
    );

    if (singleAuthorId != null) {
      SingleAuthor singleAuthorDetails = SingleAuthor.fromJson(
        response.data['data'],
      );
      return [singleAuthorDetails];
    }

    AuthorsModel authorsModel = AuthorsModel.fromJson(response.data);
    return authorsModel.data;
  } catch (exception) {
    serverErrorsHandler(exception);
    rethrow;
  }
}

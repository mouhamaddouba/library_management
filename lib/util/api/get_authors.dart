import 'package:dio/dio.dart' as network;
import 'package:library_management/util/api/server_errors_handler.dart';
import '../../model/authors_model.dart';
import 'api_links.dart';

Future<List<SingleAuthor>> getAuthorsList({int? singleAuthorId}) async {
  try {
    network.Dio dio = network.Dio();
    network.Response response = await dio.get(
      ApiLinks.domainLink +
          ApiLinks.authorsLink +
          (singleAuthorId ?? '').toString(),
    );

    if (singleAuthorId != null) {
      SingleAuthor singleAuthorDetails =
          SingleAuthor.fromJson(response.data['data']);
      return [singleAuthorDetails];
    }

    AuthorsModel authorsModel = AuthorsModel.fromJson(response.data);
    return authorsModel.data;
  } catch (exception) {
    serverErrorsHandler(exception);
  }
  return [];
}

import 'package:dio/dio.dart' as network;
import 'api_links.dart';
import 'mock/mock_interceptor.dart';

/// Creates the HTTP client used by every controller.
///
/// When [ApiLinks.useMockApi] is on, requests never leave the device: the
/// demo backend answers them with the same JSON the original server sent.
network.Dio createDio() {
  final dio = network.Dio(
    network.BaseOptions(
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 20),
      contentType: 'application/json',
    ),
  );
  if (ApiLinks.useMockApi) {
    dio.interceptors.add(MockApiInterceptor.instance);
  }
  return dio;
}

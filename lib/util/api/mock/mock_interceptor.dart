import 'dart:math';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../api_links.dart';
import 'mock_database.dart';

/// Answers every request from [MockDatabase] instead of the network, with a
/// short random delay so loading states still show like on a real server.
/// Changes (new accounts, purchases, reviews, books) are kept on the device.
class MockApiInterceptor extends Interceptor {
  MockApiInterceptor._();

  static final MockApiInterceptor instance = MockApiInterceptor._();
  static const String _stateKey = 'kMockServerStateKey';

  final MockDatabase database = MockDatabase();
  final Random _random = Random();
  bool _restored = false;

  /// Delay range in milliseconds; tests set it to zero.
  static int minLatency = 280;
  static int maxLatency = 650;

  Future<void> _restore() async {
    if (_restored) return;
    _restored = true;
    final preferences = await SharedPreferences.getInstance();
    final saved = preferences.getString(_stateKey);
    if (saved != null) database.importState(saved);
    database.onChanged = () async {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_stateKey, database.exportState());
    };
  }

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    await _restore();
    final full = options.uri.toString();
    final base = ApiLinks.domainLink;
    final path = full.startsWith(base)
        ? full.substring(base.length)
        : options.uri.path.replaceFirst('/api', '');

    final latency = maxLatency <= minLatency
        ? minLatency
        : minLatency + _random.nextInt(maxLatency - minLatency);
    if (latency > 0) {
      await Future<void>.delayed(Duration(milliseconds: latency));
    }

    final data = options.data;
    final result = database.handle(
      options.method,
      path,
      body: data is Map ? Map<String, dynamic>.from(data) : null,
      authorization: options.headers['Authorization']?.toString(),
    );

    final response = Response<dynamic>(
      requestOptions: options,
      statusCode: result.statusCode,
      data: result.body,
    );
    if (result.isOk) {
      handler.resolve(response);
    } else {
      handler.reject(
        DioException.badResponse(
          statusCode: result.statusCode,
          requestOptions: options,
          response: response,
        ),
      );
    }
  }
}

// Standalone library API server.
//
// Serves the same routes and JSON as the original library server, from the
// same in-memory database the app uses in demo mode
// (lib/util/api/mock/mock_database.dart).
//
//   cd backend && dart run bin/server.dart            # port 8080
//   PORT=9000 dart run bin/server.dart
//
// Then run the app against it:
//   flutter run --dart-define=USE_MOCK_API=false \
//     --dart-define=API_BASE_URL=http://<your-computer-ip>:8080/api

import 'dart:convert';
import 'dart:io';

// The database is shared with the app on purpose (one source of data).
// ignore: avoid_relative_lib_imports
import '../../lib/util/api/mock/mock_database.dart';

Future<void> main() async {
  final port = int.tryParse(Platform.environment['PORT'] ?? '') ?? 8080;
  final database = MockDatabase();
  final stateFile = File(
    Platform.environment['STATE_FILE'] ?? 'server_state.json',
  );
  if (stateFile.existsSync()) {
    database.importState(stateFile.readAsStringSync());
  }
  database.onChanged = () {
    stateFile.writeAsStringSync(database.exportState());
  };

  final server = await HttpServer.bind(InternetAddress.anyIPv4, port);
  stdout.writeln('Library server listening on http://0.0.0.0:$port/api');

  await for (final request in server) {
    _handle(request, database);
  }
}

Future<void> _handle(HttpRequest request, MockDatabase database) async {
  final response = request.response;
  response.headers
    ..set('Access-Control-Allow-Origin', '*')
    ..set('Access-Control-Allow-Headers', 'Authorization, Content-Type')
    ..set('Access-Control-Allow-Methods', 'GET, POST, OPTIONS')
    ..contentType = ContentType.json;

  if (request.method == 'OPTIONS') {
    response.statusCode = HttpStatus.noContent;
    await response.close();
    return;
  }

  final path = request.uri.path;
  if (!path.startsWith('/api')) {
    response.statusCode = HttpStatus.notFound;
    response.write(jsonEncode({'status': 'fail', 'message': 'Not found'}));
    await response.close();
    return;
  }

  Map<String, dynamic>? body;
  if (request.method == 'POST') {
    try {
      final raw = await utf8.decoder.bind(request).join();
      if (raw.isNotEmpty) body = jsonDecode(raw) as Map<String, dynamic>;
    } catch (_) {
      response.statusCode = HttpStatus.badRequest;
      response.write(jsonEncode({'status': 'fail', 'message': 'Invalid JSON'}));
      await response.close();
      return;
    }
  }

  final result = database.handle(
    request.method,
    path.substring(4),
    body: body,
    authorization: request.headers.value('authorization'),
  );
  response.statusCode = result.statusCode;
  response.write(jsonEncode(result.body));
  await response.close();
  stdout.writeln('${request.method} $path -> ${result.statusCode}');
}

// In-memory implementation of the library REST API.
//
// Pure Dart (only dart: imports) so it can run inside the app, behind a Dio
// interceptor, and inside the standalone dart:io server in backend/.
// It answers with exactly the JSON shapes the original server used.

import 'dart:convert';
import 'dart:math';

import 'mock_seed.dart';

class MockResponse {
  const MockResponse(this.statusCode, this.body);

  final int statusCode;
  final Map<String, dynamic> body;

  bool get isOk => statusCode >= 200 && statusCode < 300;
}

class MockDatabase {
  MockDatabase() {
    reset();
  }

  late List<Map<String, dynamic>> _authors;
  late List<Map<String, dynamic>> _books;
  late List<Map<String, dynamic>> _libraries;
  late List<Map<String, dynamic>> _users;
  late List<Map<String, dynamic>> _reviews;
  late List<Map<String, dynamic>> _bookings;
  int _sequence = 100;

  /// Called after every change, so a host can persist [exportState].
  void Function()? onChanged;

  static Map<String, dynamic> _copy(Map<String, dynamic> map) =>
      jsonDecode(jsonEncode(map)) as Map<String, dynamic>;

  void reset() {
    _authors = seedAuthors.map(_copy).toList();
    _books = seedBooks.map(_copy).toList();
    _libraries = seedLibraries.map(_copy).toList();
    _users = seedUsers.map(_copy).toList();
    _reviews = seedReviews.map(_copy).toList();
    _bookings = seedBookings.map(_copy).toList();
    _sequence = 100;
  }

  /// Everything that can change (accounts, books, reviews, bookings).
  String exportState() => jsonEncode({
    'version': 1,
    'sequence': _sequence,
    'books': _books,
    'libraries': _libraries,
    'users': _users,
    'reviews': _reviews,
    'bookings': _bookings,
  });

  void importState(String raw) {
    try {
      final data = jsonDecode(raw) as Map<String, dynamic>;
      if (data['version'] != 1) return;
      List<Map<String, dynamic>> list(String key) =>
          (data[key] as List).cast<Map<String, dynamic>>();
      _sequence = data['sequence'] as int;
      _books = list('books');
      _libraries = list('libraries');
      _users = list('users');
      _reviews = list('reviews');
      _bookings = list('bookings');
    } catch (_) {
      reset();
    }
  }

  String _nextId(String prefix) => '$prefix${_sequence++}';

  // ---------------------------------------------------------------- tokens

  static String tokenFor(String userId) =>
      'lm.${base64Url.encode(utf8.encode(userId))}.demo';

  Map<String, dynamic>? _userFromToken(String? authorization) {
    if (authorization == null) return null;
    final token = authorization.replaceFirst('Bearer ', '').trim();
    final parts = token.split('.');
    if (parts.length != 3 || parts[0] != 'lm') return null;
    try {
      final id = utf8.decode(base64Url.decode(parts[1]));
      return _users.firstWhere((u) => u['_id'] == id);
    } catch (_) {
      return null;
    }
  }

  // ------------------------------------------------------------ serialisers

  Map<String, dynamic> _publicUser(Map<String, dynamic> user) {
    final copy = _copy(user)..remove('password');
    return copy;
  }

  Map<String, dynamic> _author(String id) {
    return _copy(
      _authors.firstWhere(
        (a) => a['_id'] == id,
        orElse: () => {'_id': id, 'name': '', 'nameAr': ''},
      ),
    );
  }

  double _rating(String bookId) {
    final list = _reviews.where((r) => r['book'] == bookId).toList();
    if (list.isEmpty) return 0;
    final sum = list.fold<num>(0, (s, r) => s + (r['rating'] as num));
    return double.parse((sum / list.length).toStringAsFixed(1));
  }

  bool _owns(Map<String, dynamic>? user, String bookId) {
    if (user == null) return false;
    return _bookings.any(
      (k) => k['user'] == user['_id'] && k['book'] == bookId,
    );
  }

  Map<String, dynamic> _book(
    Map<String, dynamic> raw,
    Map<String, dynamic>? user, {
    double priceFactor = 1,
  }) {
    final book = _copy(raw);
    num scaled(String key) =>
        ((book[key] as num) * priceFactor / 500).round() * 500;
    book['price'] = scaled('price');
    book['priceForBorrow'] = scaled('priceForBorrow');
    book['eBookPrice'] = scaled('eBookPrice');
    book['author'] = _author(raw['author'] as String);
    book['rating'] = _rating(raw['_id'] as String);
    book['isOwened'] = _owns(user, raw['_id'] as String);
    book['createdAt'] ??= '2026-01-01T00:00:00.000Z';
    book['pdfLink'] ??= '';
    return book;
  }

  Map<String, dynamic> _library(
    Map<String, dynamic> raw,
    Map<String, dynamic>? user,
  ) {
    final library = _copy(raw);
    final holdings = (raw['books'] as Map).cast<String, dynamic>();
    library['books'] = [
      for (final entry in holdings.entries)
        for (final book in _books.where((b) => b['_id'] == entry.key))
          _book(book, user, priceFactor: (entry.value as num).toDouble()),
    ];
    return library;
  }

  Map<String, dynamic> _review(Map<String, dynamic> raw) {
    final review = _copy(raw);
    final user = _users.where((u) => u['_id'] == raw['user']);
    review['user'] = user.isEmpty ? null : _publicUser(user.first);
    review['createdAt'] ??= '2026-12-01T00:00:00.000Z';
    return review;
  }

  Map<String, dynamic> _booking(
    Map<String, dynamic> raw,
    Map<String, dynamic>? viewer,
  ) {
    final booking = _copy(raw);
    final book = _books.firstWhere((b) => b['_id'] == raw['book']);
    booking['book'] = _book(book, viewer);
    final owner = _users.where((u) => u['_id'] == raw['user']);
    if (owner.isNotEmpty) {
      booking['userName'] =
          '${owner.first['firstName']} ${owner.first['lastName']}';
    }
    return booking;
  }

  // ---------------------------------------------------------------- routing

  static MockResponse _error(int code, String message) =>
      MockResponse(code, {'status': 'fail', 'message': message});

  static MockResponse _ok(dynamic data, {int code = 200}) =>
      MockResponse(code, {'status': 'success', 'data': data});

  /// Handles one request. [path] is relative to `/api`, e.g. `/books/b1`.
  MockResponse handle(
    String method,
    String path, {
    Map<String, dynamic>? body,
    String? authorization,
  }) {
    final segments = Uri.parse(
      path,
    ).pathSegments.where((s) => s.isNotEmpty).toList();
    final verb = method.toUpperCase();
    if (segments.isEmpty) return _ok({'name': 'library server', 'ok': true});

    // public routes
    if (segments[0] == 'auth') {
      if (verb == 'POST' && segments.length == 2 && segments[1] == 'login') {
        return _login(body ?? {});
      }
      if (verb == 'POST' && segments.length == 2 && segments[1] == 'register') {
        return _register(body ?? {});
      }
      return _error(404, 'Not found');
    }

    final user = _userFromToken(authorization);

    switch (segments[0]) {
      case 'authors':
        if (verb != 'GET') break;
        if (segments.length == 1) {
          return _ok(_authors.map(_copy).toList());
        }
        final author = _authors.where((a) => a['_id'] == segments[1]);
        if (author.isEmpty) return _error(404, 'Author not found');
        if (segments.length == 2) return _ok(_copy(author.first));
        if (segments.length == 3 && segments[2] == 'books') {
          return _ok(
            _books
                .where((b) => b['author'] == segments[1])
                .map((b) => _book(b, user))
                .toList(),
          );
        }
        break;

      case 'books':
        if (user == null) return _error(401, 'Please sign in');
        if (segments.length == 1 && verb == 'GET') {
          return _ok(_books.map((b) => _book(b, user)).toList());
        }
        if (segments.length == 1 && verb == 'POST') {
          return _addBook(user, body ?? {});
        }
        final book = _books.where((b) => b['_id'] == segments[1]);
        if (book.isEmpty) return _error(404, 'Book not found');
        if (segments.length == 2 && verb == 'GET') {
          return _ok(_book(book.first, user));
        }
        if (segments.length == 3 && segments[2] == 'reviews' && verb == 'GET') {
          final list = _reviews
              .where((r) => r['book'] == segments[1])
              .map(_review)
              .toList()
              .reversed
              .toList();
          return _ok(list);
        }
        break;

      case 'reviews':
        if (user == null) return _error(401, 'Please sign in');
        if (verb == 'GET' && segments.length == 1) {
          return _ok(_reviews.map(_review).toList());
        }
        if (verb == 'POST' && segments.length == 1) {
          return _addReview(user, body ?? {});
        }
        break;

      case 'libraries':
        if (user == null) return _error(401, 'Please sign in');
        if (verb != 'GET') break;
        if (segments.length == 1) {
          return _ok(_libraries.map((l) => _library(l, user)).toList());
        }
        final library = _libraries.where((l) => l['_id'] == segments[1]);
        if (library.isEmpty) return _error(404, 'Library not found');
        return _ok(_library(library.first, user));

      case 'bookings':
        if (user == null) return _error(401, 'Please sign in');
        if (verb == 'GET' && segments.length == 1) {
          return _ok(_bookingsFor(user));
        }
        if (verb == 'POST' && segments.length == 1) {
          return _addBooking(user, body ?? {});
        }
        break;
    }
    return _error(404, 'Not found');
  }

  // --------------------------------------------------------------- handlers

  MockResponse _login(Map<String, dynamic> body) {
    final email = (body['email'] ?? '').toString().trim().toLowerCase();
    final password = (body['password'] ?? '').toString();
    final match = _users.where(
      (u) =>
          (u['email'] as String).toLowerCase() == email &&
          u['password'] == password,
    );
    if (match.isEmpty) return _error(401, 'Incorrect email or password');
    final user = match.first;
    return _ok({
      'accessToken': tokenFor(user['_id'] as String),
      'user': _publicUser(user),
    });
  }

  MockResponse _register(Map<String, dynamic> body) {
    final email = (body['email'] ?? '').toString().trim().toLowerCase();
    final password = (body['password'] ?? '').toString();
    final firstName = (body['firstName'] ?? '').toString().trim();
    final lastName = (body['lastName'] ?? '').toString().trim();
    final age = body['age'];
    if (!email.contains('@') ||
        password.length < 8 ||
        password != body['passwordConfirm'] ||
        firstName.isEmpty ||
        age is! int) {
      return _error(400, 'Invalid data');
    }
    if (_users.any((u) => (u['email'] as String).toLowerCase() == email)) {
      return _error(409, 'User already exists');
    }
    final user = {
      '_id': _nextId('u'),
      'firstName': firstName,
      'lastName': lastName,
      'age': age,
      'email': email,
      'password': password,
      'role': 'user',
      'image': 'avatar://${Random().nextInt(9) + 20}',
    };
    _users.add(user);
    onChanged?.call();
    return _ok(_publicUser(user), code: 201);
  }

  List<Map<String, dynamic>> _bookingsFor(Map<String, dynamic> user) {
    Iterable<Map<String, dynamic>> list;
    if (user['role'] == 'librarian' && user['library'] != null) {
      final library = _libraries.firstWhere((l) => l['_id'] == user['library']);
      final held = (library['books'] as Map).keys.toSet();
      list = _bookings.where((k) => held.contains(k['book']));
    } else {
      list = _bookings.where((k) => k['user'] == user['_id']);
    }
    final sorted = list.toList()
      ..sort(
        (a, b) =>
            (b['createdAt'] ?? '').toString().compareTo(a['createdAt'] ?? ''),
      );
    return sorted.map((k) => _booking(k, user)).toList();
  }

  MockResponse _addBooking(
    Map<String, dynamic> user,
    Map<String, dynamic> body,
  ) {
    final bookId = body['book']?.toString();
    final type = body['type']?.toString();
    if (bookId == null || !_books.any((b) => b['_id'] == bookId)) {
      return _error(400, 'Unknown book');
    }
    if (type != 'buy' && type != 'borrow') {
      return _error(400, 'Type must be buy or borrow');
    }
    final existing = _bookings.where(
      (k) => k['user'] == user['_id'] && k['book'] == bookId,
    );
    if (existing.isNotEmpty) {
      return _ok(_booking(existing.first, user));
    }
    final booking = {
      '_id': _nextId('k'),
      'user': user['_id'],
      'book': bookId,
      'type': type,
      'price': body['price'] ?? 0,
      'createdAt': DateTime.now().toUtc().toIso8601String(),
    };
    _bookings.add(booking);
    final book = _books.firstWhere((b) => b['_id'] == bookId);
    if (type == 'buy' && (book['copies'] as num) > 0 && book['ebook'] != true) {
      book['copies'] = (book['copies'] as num) - 1;
    }
    onChanged?.call();
    return _ok(_booking(booking, user), code: 201);
  }

  MockResponse _addReview(
    Map<String, dynamic> user,
    Map<String, dynamic> body,
  ) {
    final bookId = body['book']?.toString();
    final rating = body['rating'];
    if (bookId == null || !_books.any((b) => b['_id'] == bookId)) {
      return _error(400, 'Unknown book');
    }
    if (rating is! num || rating < 1 || rating > 5) {
      return _error(400, 'Rating must be between 1 and 5');
    }
    final review = {
      'id': _nextId('r'),
      'book': bookId,
      'user': user['_id'],
      'rating': rating,
      'comment': (body['comment'] ?? '').toString(),
      'createdAt': DateTime.now().toUtc().toIso8601String(),
    };
    _reviews.add(review);
    onChanged?.call();
    return _ok(_review(review), code: 201);
  }

  MockResponse _addBook(Map<String, dynamic> user, Map<String, dynamic> body) {
    if (user['role'] != 'librarian') {
      return _error(403, 'Only librarians can add books');
    }
    final title = (body['title'] ?? '').toString().trim();
    final authorId = body['author']?.toString();
    if (title.isEmpty || !_authors.any((a) => a['_id'] == authorId)) {
      return _error(400, 'Invalid data');
    }
    num number(String key, num fallback) {
      final value = body[key];
      if (value is num) return value;
      return num.tryParse(value?.toString() ?? '') ?? fallback;
    }

    final id = _nextId('b');
    final cover = (body['cover'] ?? '').toString();
    final book = {
      '_id': id,
      'title': title,
      'titleAr': (body['titleAr'] ?? '').toString().trim().isEmpty
          ? title
          : body['titleAr'],
      'description': body['description'] ?? '',
      'descriptionAr': body['descriptionAr'] ?? body['description'] ?? '',
      'author': authorId,
      'cover': cover.isEmpty
          ? 'cover://${_sequence % 10}-${_sequence % 8}'
          : cover,
      'pulbishedDate': body['pulbishedDate'] ?? '',
      'copies': number('copies', 1).toInt(),
      'price': number('price', 0),
      'priceForBorrow': number('priceForBorrow', 0),
      'eBookPrice': number('eBookPrice', 0),
      'ebook': body['ebook'] == true,
      'pdfLink': body['pdfLink'] ?? '',
      'createdAt': DateTime.now().toUtc().toIso8601String(),
    };
    _books.add(book);
    final library = _libraries.where((l) => l['_id'] == user['library']);
    if (library.isNotEmpty) {
      (library.first['books'] as Map)[id] = 1.0;
    }
    onChanged?.call();
    return _ok(_book(book, user), code: 201);
  }
}

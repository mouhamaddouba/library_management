import 'package:flutter_test/flutter_test.dart';
import 'package:library_management/util/api/mock/mock_database.dart';

void main() {
  late MockDatabase db;
  String login(String email) =>
      db
              .handle(
                'POST',
                '/auth/login',
                body: {'email': email, 'password': '12345678'},
              )
              .body['data']['accessToken']
          as String;

  setUp(() => db = MockDatabase());

  test('login returns token and user in the original shape', () {
    final result = db.handle(
      'POST',
      '/auth/login',
      body: {'email': 'demo@maktabty.app', 'password': '12345678'},
    );
    expect(result.statusCode, 200);
    final data = result.body['data'] as Map<String, dynamic>;
    expect(data['accessToken'], isNotEmpty);
    expect(data['user']['_id'], 'u1');
    expect(data['user'].containsKey('password'), isFalse);
  });

  test('wrong password is rejected with 401', () {
    final result = db.handle(
      'POST',
      '/auth/login',
      body: {'email': 'demo@maktabty.app', 'password': 'nope'},
    );
    expect(result.statusCode, 401);
  });

  test('protected routes need a token', () {
    expect(db.handle('GET', '/books').statusCode, 401);
    expect(db.handle('GET', '/authors').statusCode, 200);
  });

  test('books carry author, rating and ownership', () {
    final token = login('demo@maktabty.app');
    final books =
        db.handle('GET', '/books', authorization: 'Bearer $token').body['data']
            as List;
    expect(books, hasLength(18));
    final prophet = books.firstWhere((b) => b['_id'] == 'b6');
    expect(prophet['author']['name'], 'Gibran Khalil Gibran');
    expect(prophet['isOwened'], isTrue);
    expect(prophet['rating'], 5.0);
  });

  test('libraries list their books with their own prices', () {
    final token = login('demo@maktabty.app');
    final libraries =
        db
                .handle('GET', '/libraries', authorization: 'Bearer $token')
                .body['data']
            as List;
    expect(libraries, hasLength(4));
    final l2 = libraries.firstWhere((l) => l['_id'] == 'l2');
    final midaq = (l2['books'] as List).firstWhere((b) => b['_id'] == 'b1');
    expect(midaq['price'], 49500);
  });

  test('borrowing adds the book to the shelf once', () {
    final token = login('demo@maktabty.app');
    final auth = 'Bearer $token';
    final before =
        (db.handle('GET', '/bookings', authorization: auth).body['data']
                as List)
            .length;
    final created = db.handle(
      'POST',
      '/bookings',
      authorization: auth,
      body: {'type': 'borrow', 'book': 'b4', 'price': 4000},
    );
    expect(created.statusCode, 201);
    db.handle(
      'POST',
      '/bookings',
      authorization: auth,
      body: {'type': 'borrow', 'book': 'b4', 'price': 4000},
    );
    final after =
        (db.handle('GET', '/bookings', authorization: auth).body['data']
                as List)
            .length;
    expect(after, before + 1);
  });

  test('register then login, duplicate email gives 409', () {
    final body = {
      'firstName': 'Rami',
      'lastName': 'Aziz',
      'age': 30,
      'email': 'rami@example.com',
      'password': '12345678',
      'passwordConfirm': '12345678',
    };
    expect(db.handle('POST', '/auth/register', body: body).statusCode, 201);
    expect(db.handle('POST', '/auth/register', body: body).statusCode, 409);
    expect(login('rami@example.com'), isNotEmpty);
  });

  test('reviews are added with their author', () {
    final token = login('demo@maktabty.app');
    final created = db.handle(
      'POST',
      '/reviews',
      authorization: 'Bearer $token',
      body: {'book': 'b4', 'comment': 'Great', 'rating': 4},
    );
    expect(created.statusCode, 201);
    expect(created.body['data']['user']['firstName'], 'Sara');
  });

  test('a librarian sees the sales of their library and can add books', () {
    final token = login('librarian@maktabty.app');
    final auth = 'Bearer $token';
    final sales =
        db.handle('GET', '/bookings', authorization: auth).body['data'] as List;
    expect(sales, isNotEmpty);
    expect(sales.first['userName'], isNotEmpty);
    final added = db.handle(
      'POST',
      '/books',
      authorization: auth,
      body: {
        'title': 'New book',
        'author': 'a2',
        'copies': 2,
        'price': 10000,
        'priceForBorrow': 1000,
        'eBookPrice': 3000,
      },
    );
    expect(added.statusCode, 201);
    final library =
        db.handle('GET', '/libraries/l1', authorization: auth).body['data']
            as Map;
    expect(
      (library['books'] as List).any((b) => b['title'] == 'New book'),
      isTrue,
    );
  });

  test('state survives export and import', () {
    final token = login('demo@maktabty.app');
    db.handle(
      'POST',
      '/bookings',
      authorization: 'Bearer $token',
      body: {'type': 'buy', 'book': 'b8', 'price': 35000},
    );
    final saved = db.exportState();
    final other = MockDatabase()..importState(saved);
    final books =
        other
                .handle('GET', '/books', authorization: 'Bearer $token')
                .body['data']
            as List;
    expect(books.firstWhere((b) => b['_id'] == 'b8')['isOwened'], isTrue);
  });
}

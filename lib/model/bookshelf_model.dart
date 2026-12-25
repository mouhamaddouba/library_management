import 'books_model.dart';

class BookshelfModel {
  BookshelfModel({
    required this.data,
  });
  late final List<SingleBookshelf> data;

  BookshelfModel.fromJson(Map<String, dynamic> json) {
    data = List.from(json['data'])
        .map((e) => SingleBookshelf.fromJson(e))
        .toList();
  }
}

class SingleBookshelf {
  SingleBookshelf({
    required this.id,
    required this.user,
    required this.book,
    required this.type,
    required this.price,
  });
  late final String id;
  late final String user;
  late final SingleBook book;
  late final String type;
  late final double price;

  SingleBookshelf.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    user = json['user'] ?? '';
    book = SingleBook.fromJson(json['book'], isFromBookShelf: true);
    type = json['type'] ?? 'borrow';
    price = (json['price'] ?? 0) * 1.0;
  }
}

import 'login_model.dart';

class ReviewsModel {
  ReviewsModel({required this.data});
  late final List<SingleReview> data;

  ReviewsModel.fromJson(Map<String, dynamic> json) {
    data = List.from(
      json['data'],
    ).map((e) => SingleReview.fromJson(e)).toList();
  }
}

class SingleReview {
  SingleReview({
    required this.comment,
    required this.rating,
    required this.book,
    required this.id,
    this.user,
  });
  late final String comment;
  late final double rating;
  late final String book;
  late final String? id;
  User? user;
  DateTime? createdAt;

  SingleReview.fromJson(Map<String, dynamic> json) {
    comment = json['comment'] ?? '';
    rating = (json['rating'] ?? 0) * 1.0;
    book = json['book'];
    id = json['id'] ?? '';
    createdAt = DateTime.tryParse(json['createdAt']?.toString() ?? '');
    if (json['user'] != null) {
      user = User.fromJson(json['user']);
    }
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['comment'] = comment;
    data['rating'] = rating;
    data['book'] = book;
    return data;
  }
}

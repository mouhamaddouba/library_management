import 'package:get/get.dart';
import 'package:library_management/model/authors_model.dart';
import 'package:library_management/util/constants/const_locales.dart';

class BooksModel {
  BooksModel({required this.data});
  late final List<SingleBook> data;

  BooksModel.fromJson(Map<String, dynamic> json) {
    data = List.from(json['data']).map((e) => SingleBook.fromJson(e)).toList();
  }
}

class SingleBook {
  SingleBook({
    required this.id,
    required this.cover,
    required this.title,
    required this.description,
    required this.copies,
    required this.publishedDate,
    required this.eBookPrice,
    required this.price,
    required this.priceForBorrow,
    required this.ebook,
    required this.author,
    required this.createdAt,
    required this.pdfLink,
  });
  late final String cover;
  late final String title;
  late final String description;
  late final int copies;
  late final DateTime publishedDate;
  late final double eBookPrice;
  late final double price;
  late final double priceForBorrow;
  late final bool ebook;
  late final SingleAuthor author;
  late final String createdAt;
  late final String id;
  late final double rating;
  late final String pdfLink;
  final RxBool? isOwned = false.obs;
  RxDouble readPercentage = 0.0.obs;

  SingleBook.fromJson(
    Map<String, dynamic> json, {
    bool isFromBookShelf = false,
  }) {
    id = json['id'] ?? json['_id'];
    cover = json['cover'] ?? '';
    title =
        (Get.locale == kArabicLocale ? json['titleAr'] : json['title']) ?? '';
    pdfLink = json['pdfLink'] ?? '';
    description =
        (Get.locale == kArabicLocale
            ? json['descriptionAr']
            : json['description']) ??
        '';
    copies = (json['copies'] as num?)?.toInt() ?? 0;
    publishedDate =
        DateTime.tryParse(json['pulbishedDate'] ?? '') ?? DateTime.now();
    eBookPrice = (json['eBookPrice'] ?? 1000) * 1.0;
    price = (json['price'] ?? 100000) * 1.0;
    priceForBorrow = (json['priceForBorrow'] ?? 100) * 1.0;
    ebook = json['ebook'] ?? false;
    rating = (json['rating'] ?? 0.0) * 1.0;
    isOwned?.value = isFromBookShelf ? true : json['isOwened'] ?? false;
    author = SingleAuthor.fromJson(json['author'] ?? {});
    createdAt = (json['createdAt'] ?? DateTime.now().toIso8601String())
        .toString();
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['cover'] = cover;
    data['title'] = title;
    data['titleAr'] = title;
    data['description'] = description;
    data['descriptionAr'] = description;
    data['copies'] = copies;
    data['eBookPrice'] = eBookPrice;
    data['price'] = price;
    data['priceForBorrow'] = priceForBorrow;
    data['ebook'] = ebook;
    data['createdAt'] = createdAt;
    data['cover'] = cover;
    data['pulbishedDate'] = publishedDate.toIso8601String();
    data['author'] = author.toJson();
    data['isOwened'] = isOwned?.value;
    data['rating'] = rating;
    data['pdfLink'] = pdfLink;
    return data;
  }
}

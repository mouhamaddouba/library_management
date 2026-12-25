import '../util/constants/const_locales.dart';
import 'books_model.dart';
import 'package:get/get.dart';

class LibrariesModel {
  LibrariesModel({required this.data});
  late final List<SingleLibrary> data;

  LibrariesModel.fromJson(Map<String, dynamic> json) {
    data = List.from(
      json['data'],
    ).map((e) => SingleLibrary.fromJson(e)).toList();
  }
}

class SingleLibrary {
  SingleLibrary({
    required this.name,
    required this.description,
    required this.lat,
    required this.lng,
    required this.books,
    required this.id,
  });
  late final String id;
  late final String name;
  late final String description;
  late final double lat;
  late final double lng;
  late final List<SingleBook> books;

  SingleLibrary.fromJson(Map<String, dynamic> json) {
    id = json['_id'] ?? json['id'] ?? '';
    name = (Get.locale == kArabicLocale ? json['nameAr'] : json['name']) ?? '';
    description =
        (Get.locale == kArabicLocale
            ? json['descriptionAr']
            : json['description']) ??
        '';
    lat = (json['lat'] as num?)?.toDouble() ?? 0.0;
    lng = (json['lng'] as num?)?.toDouble() ?? 0.0;
    books = List.from(
      json['books'] ?? [],
    ).map((e) => SingleBook.fromJson(e)).toList();
  }
}

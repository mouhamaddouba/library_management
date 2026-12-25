import 'package:library_management/util/constants/const_locales.dart';
import 'package:get/get.dart';

class AuthorsModel {
  AuthorsModel({required this.data});
  late final List<SingleAuthor> data;

  AuthorsModel.fromJson(Map<String, dynamic> json) {
    data = List.from(
      json['data'],
    ).map((e) => SingleAuthor.fromJson(e)).toList();
  }
}

class SingleAuthor {
  SingleAuthor({
    required this.id,
    required this.name,
    required this.bio,
    required this.picture,
  });
  late final String id;
  late final String name;
  late final String bio;
  late final String picture;

  SingleAuthor.fromJson(Map<String, dynamic> json) {
    id = json['_id'] ?? '';
    name = (Get.locale == kArabicLocale ? json['nameAr'] : json['name']) ?? '';
    bio = (Get.locale == kArabicLocale ? json['bioAr'] : json['bio']) ?? '';
    picture = json['picture'] ?? '';
    _raw = json;
  }

  Map<String, dynamic> _raw = const {};

  Map<String, dynamic> toJson() => _raw.isNotEmpty
      ? _raw
      : {'_id': id, 'name': name, 'bio': bio, 'picture': picture};
}

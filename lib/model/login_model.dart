class LoginModel {
  LoginModel({required this.data});
  late final UserData data;

  LoginModel.fromJson(Map<String, dynamic> json) {
    data = UserData.fromJson(json['data']);
  }
}

class UserData {
  UserData({required this.accessToken, required this.user});
  late final String accessToken;
  late final User user;

  UserData.fromJson(Map<String, dynamic> json) {
    accessToken = json['accessToken'] ?? '';
    user = User.fromJson(json['user']);
  }
}

class User {
  User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.age,
    required this.email,
    required this.role,
    this.libraryId,
    this.image = '',
  });
  late final String id;
  late final String firstName;
  late final String lastName;
  late final int age;
  late final String email;
  late final String role;
  late final String image;

  String get fullName => '$firstName $lastName'.trim();

  bool get isLibrarian => role.toLowerCase() != 'user';
  late final String? libraryId;

  User.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    firstName = json['firstName'] ?? '';
    lastName = json['lastName'] ?? '';
    age = (json['age'] as num?)?.toInt() ?? 0;
    email = json['email'] ?? '';
    role = json['role'] ?? 'user';
    image = json['image'] ?? '';
    libraryId = json['library'];
  }
}

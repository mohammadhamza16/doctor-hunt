import '../../domain/entities/user.dart';

class UserModel extends User {
  final String? token;

  UserModel({
    required String id,
    required String email,
    required String name,
    required String phoneNumber,
    this.token,
  }) : super(id: id, email: email, name: name, phoneNumber: phoneNumber);

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String? ?? '',
      email: json['email'] as String? ?? '',
      name: json['name'] as String? ?? '',
      phoneNumber:
          json['phoneNumber'] as String? ??
          json['phone_number'] as String? ??
          '',
      token: json['token'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'phoneNumber': phoneNumber,
      if (token != null) 'token': token,
    };
  }
}

import 'package:adot_doctor/features/authentication/domain/entities/login_entity.dart';

class LoginModel extends LoginEntity {
  LoginModel({
    required super.isVerified,
    required super.profileComplete,
    required super.token
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      isVerified: json['isVerified'],
      profileComplete: json['profileComplete'],
      token: json['token'],
    );
  }
}

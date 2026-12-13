import 'package:adot_mobile/features/authentication/domain/entities/log_in_entity.dart';

class LoginModel extends LoginEntity {
  LoginModel({
    required super.id,
    required super.token,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      id: json['user']["_id"],
      token: json['tokens']['accessToken'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'token': token,
    };
  }
}

import 'package:adot_mobile/features/authentication/domain/entities/sign_up_entity.dart';

class SignUpModel extends SignUpEntity {
  SignUpModel({
    required super.id,
    required super.token,
  });

  factory SignUpModel.fromJson(Map<String, dynamic> json) {
    return SignUpModel(
      id: json['user']["_id"],
      token: json['token']['accessToken'],
    );
  }
}

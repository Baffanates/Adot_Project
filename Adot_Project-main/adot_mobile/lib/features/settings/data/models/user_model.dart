import 'package:adot_mobile/features/settings/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({
    super.firstName,
    super.lastName,
    super.phoneNumber,
    super.profileImage,
    super.lastMenstrualCycle,
    super.firstUltraSoundDate,
    super.trimester,
    super.gestationalAge,
    super.email,
    super.bloodType,
    super.dueDate,
    super.score,
  });

  factory UserModel.fromJson(Map<dynamic, dynamic> json) {
    return UserModel(
      firstName: json['firstName'],
      lastName: json['lastName'],
      phoneNumber: json['phoneNumber'],
      email: json['email'],
      profileImage: json['profileImage'],
      lastMenstrualCycle: DateTime.tryParse(json['lastManstrialCycle'] ?? ''),
      firstUltraSoundDate: DateTime.tryParse(json['firstUltrasoundDate'] ?? ''),
      trimester: json['trimester'],
      bloodType: json['bloodType'],
      gestationalAge: json['gestationalAge'],
      score: json["coin"],
    );
  }
  factory UserModel.fromJsonForUpdate(Map<String, dynamic> json) {
    return UserModel(
      firstName: json['firstName'],
      lastName: json['lastName'],
      phoneNumber: json['phoneNumber'],
      email: json['email'],
      profileImage: json['profileImage'],
      lastMenstrualCycle: DateTime.tryParse(json['lastManstrialCycle'] ?? ''),
      firstUltraSoundDate: DateTime.tryParse(json['firstUltrasoundDate'] ?? ''),
      trimester: json['trimester'],
      bloodType: json['bloodType'],
      gestationalAge: json['gestationalAge'],
      dueDate: DateTime.tryParse(json['dueDate'] ?? ''),
      score: json["coin"],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'phoneNumber': phoneNumber,
      'email': email,
      'profileImage': profileImage,
      'lastManstrialCycle': lastMenstrualCycle?.toIso8601String(),
      'firstUltrasoundDate': firstUltraSoundDate?.toIso8601String(),
      'trimester': trimester,
      'bloodType': bloodType,
      'gestationalAge': gestationalAge,
      'dueDate': dueDate?.toIso8601String(),
      'score': score,
    };
  }
}

import 'package:adot_doctor/features/authentication/domain/entities/doctor_entity.dart';

class DoctorModel extends DoctorEntity {
  DoctorModel({
    required super.id,
    required super.firstName,
    required super.lastName,
    required super.email,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    return DoctorModel(
      id: json['user']['_id'],
      firstName: json['user']['firstName'],
      lastName: json['user']['lastName'],
      email: json['user']['email'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
    };
  }
}



import 'package:adot_mobile/features/doctor_request/domain/entity/doctor_entity.dart';

class DoctorModel extends DoctorEntity {
  DoctorModel({
    required super.id,
    required super.firstName,
    required super.lastName,
    required super.email,
    required super.fieldOfSpecialization,
    required super.timeAvailablity,
    required super.yearOfExperince,
    required super.requestStatus,
    required super.documentId,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    return DoctorModel(
      id: json['doctor']['_id'],
      firstName: json['doctor']['firstName'],
      lastName: json['doctor']['lastName'],
      email: json['doctor']['email'],
      fieldOfSpecialization: json['doctor']['fieldOfSpecialization'],
      timeAvailablity: json['doctor']['timeAvailablity'],
      yearOfExperince: json['doctor']['yearOfExperince'],
      requestStatus: json['requestStatus'],
      documentId: json['_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
    };
  }
}

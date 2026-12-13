import 'package:adot_doctor/features/authentication/domain/entities/hospital_entity.dart';

class HospitalModel extends HospitalEntity {
  HospitalModel({
    required super.id,
    required super.name,
    super.city,
    super.country,
  });

  factory HospitalModel.fromJson(Map<String, dynamic> json) {
    return HospitalModel(
      id: json['_id'],
      name: json['name'],
      city: json['city'],
      country: json['country'],
    );
  }
}

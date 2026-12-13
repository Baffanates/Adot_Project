import 'package:adot_doctor/features/homepage/domain/entities/homepage_entity.dart';

class HomepageModel extends HomepageEntity {
  HomepageModel({
    required super.patients,
    required super.appointments,
  });

  factory HomepageModel.fromJson(Map<String, dynamic> json) {
    return HomepageModel(
      patients: json['patients'],
      appointments: json['appointments'],
    );
  }
}

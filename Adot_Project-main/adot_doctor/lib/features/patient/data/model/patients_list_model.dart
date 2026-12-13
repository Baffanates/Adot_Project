import 'package:adot_doctor/features/patient/data/model/Patient_model.dart';
import 'package:adot_doctor/features/patient/domain/entities/patients_list_entity.dart';

class PatientListModel extends PatientsListEntity {
  PatientListModel({required super.count, required super.patients});

  factory PatientListModel.fromJson(Map<String, dynamic> json) {
    return PatientListModel(
      count: json['count'],
      patients: json['patient']
          .map<PatientModel>((e) => PatientModel.fromJson2(e))
          .toList(),
    );
  }
}

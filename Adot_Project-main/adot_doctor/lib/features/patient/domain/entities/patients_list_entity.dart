import 'package:adot_doctor/features/patient/domain/entities/patient_entity.dart';

class PatientsListEntity {
  int count;
  List<PatientEntity> patients;

  PatientsListEntity({
    required this.count,
    required this.patients,
  });
}

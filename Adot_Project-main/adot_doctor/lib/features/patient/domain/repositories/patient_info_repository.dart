import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/features/patient/domain/entities/patient_entity.dart';
import 'package:adot_doctor/features/patient/domain/entities/patient_note_entity.dart';
import 'package:adot_doctor/features/patient/domain/entities/patients_list_entity.dart';
import 'package:adot_doctor/features/patient/domain/usecases/addNewPatientUsecase.dart';
import 'package:adot_doctor/features/patient/domain/usecases/addPateientNoteUsecase.dart';
import 'package:adot_doctor/features/patient/domain/usecases/editPatientNoteUsecase.dart';
import 'package:adot_doctor/features/patient/domain/usecases/edit_patient_info_usecase.dart';
import 'package:adot_doctor/features/patient/domain/usecases/get_patients_usecase.dart';
import 'package:dartz/dartz.dart';

abstract class PatientInfoRepository {
  Future<Either<Failure, PatientEntity>> getPatientInfo(String patientId);
  Future<Either<Failure, EditPatientInfoParam>> editPatientInfo(
      EditPatientInfoParam params);
  Future<Either<Failure, PatientsListEntity>> getPatients(
      GetPatientsParam params);
  Future<Either<Failure, PatientsListEntity>> getPatientsNext30Days(
      GetPatientsParam params);
  Future<Either<Failure, PatientEntity>> searchPatientInfo(String phoneNumber);
  Future<Either<Failure, void>> addPatientDoctor(String patientId);
  Future<Either<Failure, void>> addNewPatient(AddNewPatientParam params);
  Future<Either<Failure, void>> deletePatientNote(String id);
  Future<Either<Failure, List<PatientNoteEntity>>> getPatientNotes(
      String patientId);
  Future<Either<Failure, void>> addPatientNote(AddPatientNoteParam params);
  Future<Either<Failure, void>> editPatientNote(EditPatientNoteParam params);
}

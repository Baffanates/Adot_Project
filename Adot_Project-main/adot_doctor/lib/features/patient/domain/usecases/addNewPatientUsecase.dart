import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/patient/domain/repositories/patient_info_repository.dart';
import 'package:dartz/dartz.dart';

class AddNewPatientUsecase extends UseCase<void, AddNewPatientParam> {
  PatientInfoRepository patientInfoRepository;
  AddNewPatientUsecase(this.patientInfoRepository);
  @override
  Future<Either<Failure, void>> call(AddNewPatientParam params) async {
    return await patientInfoRepository.addNewPatient(params);
  }
}

class AddNewPatientParam {
  String firstName;
  String lastName;
  String? phoneNumber;
  String? email;
  DateTime? lmp;
  DateTime? firstUltrasoundDate;
  int? gestationalAge;

  AddNewPatientParam(
      {required this.firstName,
      required this.lastName,
      required this.phoneNumber,
      required this.email,
      required this.lmp,
      required this.firstUltrasoundDate,
      required this.gestationalAge});
}

import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/patient/domain/repositories/patient_info_repository.dart';
import 'package:dartz/dartz.dart';

class AddPatientDoctorUsecase extends UseCase<void, AddpatientdoctorParams> {
  PatientInfoRepository patientInfoRepository;

  AddPatientDoctorUsecase({required this.patientInfoRepository});

  @override
  Future<Either<Failure, void>> call(AddpatientdoctorParams params) async {
    return await patientInfoRepository.addPatientDoctor(params.patientId);
  }
}

class AddpatientdoctorParams {
  String patientId;

  AddpatientdoctorParams({required this.patientId});
}

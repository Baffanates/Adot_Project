import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/patient/domain/entities/patient_entity.dart';
import 'package:adot_doctor/features/patient/domain/repositories/patient_info_repository.dart';
import 'package:dartz/dartz.dart';

class SearchPatientUsecase extends UseCase<PatientEntity, SearchPatientParam> {
  PatientInfoRepository patientInfoRepository;

  SearchPatientUsecase({required this.patientInfoRepository});

  @override
  Future<Either<Failure, PatientEntity>> call(SearchPatientParam params) async {
    return await patientInfoRepository.searchPatientInfo(params.phoneNumber);
  }
}

class SearchPatientParam {
  String phoneNumber;

  SearchPatientParam({required this.phoneNumber});
}

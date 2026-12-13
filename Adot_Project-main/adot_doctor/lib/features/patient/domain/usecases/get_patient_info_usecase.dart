import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/patient/domain/entities/patient_entity.dart';
import 'package:adot_doctor/features/patient/domain/repositories/patient_info_repository.dart';
import 'package:dartz/dartz.dart';

class GetPatientInfoUsecase extends UseCase<PatientEntity, GetPatientParam> {
  PatientInfoRepository patientInfoRepository;

  GetPatientInfoUsecase({required this.patientInfoRepository});

  @override
  Future<Either<Failure, PatientEntity>> call(GetPatientParam params) async {
    return await patientInfoRepository.getPatientInfo(params.patientId);
  }
}

class GetPatientParam {
  String patientId;

  GetPatientParam({required this.patientId});
}

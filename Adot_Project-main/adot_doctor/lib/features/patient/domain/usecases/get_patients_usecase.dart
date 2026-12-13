import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/patient/domain/entities/patient_entity.dart';
import 'package:adot_doctor/features/patient/domain/entities/patients_list_entity.dart';
import 'package:adot_doctor/features/patient/domain/repositories/patient_info_repository.dart';
import 'package:dartz/dartz.dart';

class GetPatientsUseCase extends UseCase<PatientsListEntity, GetPatientsParam> {
  PatientInfoRepository patientInfoRepository;

  GetPatientsUseCase({required this.patientInfoRepository});

  @override
  Future<Either<Failure, PatientsListEntity>> call(
      GetPatientsParam params) async {
    return await patientInfoRepository.getPatients(params);
  }
}

class GetPatientsParam {
  String query;
  String? trimester;
  String? status;
  String? sortBy;
  int limit;
  int pageNumber;
  String? order;

  GetPatientsParam(
      {required this.query,
      this.trimester,
      this.status,
      this.sortBy,
      required this.limit,
      required this.pageNumber,
      this.order});
}

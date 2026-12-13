import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
// ignore: unused_import
import 'package:adot_doctor/features/patient/domain/entities/patient_entity.dart';
import 'package:adot_doctor/features/patient/domain/entities/patients_list_entity.dart';
import 'package:adot_doctor/features/patient/domain/repositories/patient_info_repository.dart';
import 'package:adot_doctor/features/patient/domain/usecases/get_patients_usecase.dart';
import 'package:dartz/dartz.dart';

class GetPatientsNext30DaysUseCase extends UseCase<PatientsListEntity, GetPatientsParam> {
  PatientInfoRepository patientInfoRepository;

  GetPatientsNext30DaysUseCase({required this.patientInfoRepository});

  @override
  Future<Either<Failure, PatientsListEntity>> call(
      GetPatientsParam params) async {
    return await patientInfoRepository.getPatients(params);
  }
}
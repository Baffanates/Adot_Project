import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/vitals/domain/entity/blood_pressure_entity.dart';
import 'package:adot_doctor/features/vitals/domain/repositories/vital_repository.dart';
import 'package:dartz/dartz.dart';

class GetBloodPressureListUsecase
    extends UseCase<List<BloodPressureEntity>, GetBloodPressureParam> {
  VitalsRepository _repository;
  GetBloodPressureListUsecase(this._repository);
  @override
  Future<Either<Failure, List<BloodPressureEntity>>> call(
          GetBloodPressureParam params) =>
      _repository.getBloodPressureList(patientId: params.patientId);
}

class GetBloodPressureParam {
  String patientId;
  GetBloodPressureParam({required this.patientId});
}

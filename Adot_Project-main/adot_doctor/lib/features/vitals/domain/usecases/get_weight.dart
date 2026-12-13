import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/vitals/domain/entity/weightEntity.dart';
import 'package:adot_doctor/features/vitals/domain/repositories/vital_repository.dart';
import 'package:dartz/dartz.dart';

class GetWeightListusecase extends UseCase<List<WeightEntity>, WeightParam> {
  VitalsRepository _repository;
  GetWeightListusecase(this._repository);
  @override
  Future<Either<Failure, List<WeightEntity>>> call(WeightParam params) =>
      _repository.getWeightList(patientId: params.patientId);
}

class WeightParam {
  String patientId;
  WeightParam({required this.patientId});
}

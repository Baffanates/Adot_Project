import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/vitals/domain/entity/graph_entity.dart';
import 'package:adot_doctor/features/vitals/domain/repositories/vital_repository.dart';

import 'package:dartz/dartz.dart';

class GetWeightGraphElementUsecase
    extends UseCase<List<GraphEntity>, GetWeightGraphParam> {
  final VitalsRepository _repository;

  GetWeightGraphElementUsecase({required VitalsRepository repository})
      : _repository = repository;
  @override
  Future<Either<Failure, List<GraphEntity>>> call(GetWeightGraphParam params) =>
      _repository.getWeightGraphElement(
          month: params.month, year: params.year, patientId: params.patientId);
}

class GetWeightGraphParam {
  final int month;
  final int year;
  final String patientId;
  GetWeightGraphParam(
      {required this.month, required this.year, required this.patientId});
}

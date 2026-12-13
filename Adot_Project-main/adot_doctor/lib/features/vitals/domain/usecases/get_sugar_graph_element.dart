import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/vitals/domain/entity/graph_entity.dart';
import 'package:adot_doctor/features/vitals/domain/repositories/vital_repository.dart';
import 'package:dartz/dartz.dart';

class GetSugarGraphElementUsecase
    extends UseCase<List<GraphEntity>, GetSugarElementParam> {
  final VitalsRepository _repository;
  GetSugarGraphElementUsecase(this._repository);

  @override
  Future<Either<Failure, List<GraphEntity>>> call(
          GetSugarElementParam params) =>
      _repository.getSugarGraphElement(
          month: params.month, year: params.year, patientId: params.patientId);
}

class GetSugarElementParam {
  final int month;
  final int year;
  final String patientId;
  GetSugarElementParam(
      {required this.month, required this.year, required this.patientId});
}

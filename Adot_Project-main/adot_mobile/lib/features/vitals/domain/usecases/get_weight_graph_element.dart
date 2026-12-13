import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/vitals/domain/entities/graph_entity.dart';
import 'package:adot_mobile/features/vitals/domain/repositories/vitals_repository.dart';
import 'package:dartz/dartz.dart';

class GetWeightGraphElement
    extends UseCase<List<GraphEntity>, GetWeightGraphParam> {
  final VitalsRepository _repository;

  GetWeightGraphElement({required VitalsRepository repository})
      : _repository = repository;
  @override
  Future<Either<Failure, List<GraphEntity>>> call(GetWeightGraphParam params) =>
      _repository.getWeightGraphElement(month: params.month, year: params.year);
}

class GetWeightGraphParam {
  final int month;
  final int year;

  GetWeightGraphParam({required this.month, required this.year});
}

import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/vitals/domain/entities/graph_entity.dart';
import 'package:adot_mobile/features/vitals/domain/repositories/vitals_repository.dart';
import 'package:dartz/dartz.dart';

class GetSugarGraphElementUsecase
    extends UseCase<List<GraphEntity>, GetSugarElementParam> {
  final VitalsRepository _repository;
  GetSugarGraphElementUsecase(this._repository);

  @override
  Future<Either<Failure, List<GraphEntity>>> call(
          GetSugarElementParam params) =>
      _repository.getSugarGraphElement(month: params.month, year: params.year);
}

class GetSugarElementParam {
  final int month;
  final int year;

  GetSugarElementParam({required this.month, required this.year});
}

import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/vitals/domain/entities/weightEntity.dart';
import 'package:adot_mobile/features/vitals/domain/repositories/vitals_repository.dart';
import 'package:dartz/dartz.dart';

class GetWeightListusecase extends UseCase<List<WeightEntity>, WeightParam> {
  VitalsRepository _repository;
  GetWeightListusecase(this._repository);
  @override
  Future<Either<Failure, List<WeightEntity>>> call(WeightParam params) =>
      _repository.getWeightList();
}

class WeightParam {}

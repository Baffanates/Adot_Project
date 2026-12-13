import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/vitals/domain/entities/sugar_level_entity.dart';
import 'package:adot_mobile/features/vitals/domain/repositories/vitals_repository.dart';

import 'package:dartz/dartz.dart';

class GetSugarLevelUsecase
    extends UseCase<List<SugarLevelEntity>, GetSugarLevelParam> {
  VitalsRepository _repository;
  GetSugarLevelUsecase(this._repository);
  @override
  Future<Either<Failure, List<SugarLevelEntity>>> call(
          GetSugarLevelParam params) =>
      _repository.getSugarLevelList();
}

class GetSugarLevelParam {}

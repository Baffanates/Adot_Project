import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/vitals/domain/repositories/vitals_repository.dart';
import 'package:dartz/dartz.dart';

class DeleteSugarLevelUsecase extends UseCase<void, DeleteSugarLevelParam> {
  VitalsRepository _repository;
  DeleteSugarLevelUsecase(this._repository);
  @override
  Future<Either<Failure, void>> call(DeleteSugarLevelParam params) =>
      _repository.deleteSugarlever(params.sugarId);
}

class DeleteSugarLevelParam {
  String sugarId;
  DeleteSugarLevelParam(this.sugarId);
}

import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/vitals/domain/repositories/vitals_repository.dart';
import 'package:dartz/dartz.dart';

class DeleteWeightUsecase extends UseCase<void, DeleteWeightParam> {
  VitalsRepository _repository;
  DeleteWeightUsecase(this._repository);
  @override
  Future<Either<Failure, void>> call(DeleteWeightParam params) =>
      _repository.deleteWeight(params.weightId);
}

class DeleteWeightParam {
  String weightId;
  DeleteWeightParam(this.weightId);
}

import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/vitals/domain/repositories/vitals_repository.dart';
import 'package:dartz/dartz.dart';

class DeleteBloodPressureUsecase
    extends UseCase<void, DeleteBloodPressureParam> {
  VitalsRepository _repository;
  DeleteBloodPressureUsecase(this._repository);
  @override
  Future<Either<Failure, void>> call(DeleteBloodPressureParam params) =>
      _repository.deleteBloodPressurelever(params.BpId);
}

class DeleteBloodPressureParam {
  String BpId;
  DeleteBloodPressureParam(this.BpId);
}

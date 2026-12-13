import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/vitals/domain/entity/sugar_level_entity.dart';
import 'package:adot_doctor/features/vitals/domain/repositories/vital_repository.dart';
import 'package:dartz/dartz.dart';

class GetSugarLevelUsecase
    extends UseCase<List<SugarLevelEntity>, GetSugarLevelParam> {
  VitalsRepository _repository;
  GetSugarLevelUsecase(this._repository);
  @override
  Future<Either<Failure, List<SugarLevelEntity>>> call(
          GetSugarLevelParam params) =>
      _repository.getSugarLevelList(patientId: params.patientId);
}

class GetSugarLevelParam {
  String patientId;
  GetSugarLevelParam({required this.patientId});
}
